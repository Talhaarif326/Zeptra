// Keep success and error responses in the same envelope expected by API clients.
class ApiResponse {
  constructor(status, statusCode, message, data) {
    this.status = status;
    this.statusCode = statusCode;
    this.message = message;
    this.data = data;
  }
}
export default ApiResponse;
