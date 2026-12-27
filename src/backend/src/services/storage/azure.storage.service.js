const { BlobServiceClient } = require("@azure/storage-blob");
const crypto = require("crypto");

class AzureBlobService {
  constructor() {
    // Hỗ trợ 2 cách xác thực: Connection String (đơn giản) hoặc Managed Identity
    this.connectionString = process.env.AZURE_STORAGE_CONNECTION_STRING;
    this.containerName = process.env.AZURE_STORAGE_CONTAINER_NAME || "assets";
    this.cdnEndpoint = process.env.CDN_ENDPOINT; // Azure CDN hostname (tương đương CloudFront domain)

    if (this.connectionString) {
      this.blobServiceClient = BlobServiceClient.fromConnectionString(
        this.connectionString,
      );
      this.containerClient = this.blobServiceClient.getContainerClient(
        this.containerName,
      );
    } else {
      // Nếu không có connection string, sẽ dùng Managed Identity (sau này mở rộng)
      throw new Error(
        "AZURE_STORAGE_CONNECTION_STRING is required for Azure Blob Storage",
      );
    }
  }

  async uploadFile(file) {
    const fileExtension = file.originalname.split(".").pop();
    const fileName = `${crypto.randomBytes(16).toString("hex")}.${fileExtension}`;

    const blockBlobClient = this.containerClient.getBlockBlobClient(
      `products/${fileName}`,
    );

    await blockBlobClient.uploadData(file.buffer, {
      blobHTTPHeaders: { blobContentType: file.mimetype },
    });

    // Trả về URL qua CDN nếu có, ngược lại trả về URL trực tiếp của blob
    if (this.cdnEndpoint) {
      return `https://${this.cdnEndpoint}/products/${fileName}`;
    }
    return blockBlobClient.url;
  }
}

module.exports = AzureBlobService;
