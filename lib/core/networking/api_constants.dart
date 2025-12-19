class ApiConstants {
  static const String Url = "http://10.232.224.190:8000/";

  static const String api = "api/";
  static const String apiBaseUrl = Url + api;
  static const String login = "Login";
  static const String logout = "Logout";
  static const String getTransactionsForCustomar = "GetTransactionsForCustomar";
  static const String sendInquiry = "SendInquiry";
  static const saveDeviceToken = 'SaveDeviceToken';
}

class ApiErrors {
  static const String connectionTimeout =
      "Connection timeout. Please try again later.";
  static const String unknown =
      "An unexpected error occurred. Please try again.";
  static const String receiveTimeout =
      "Server took too long to respond. Please try again.";
  static const String badResponse = "Invalid data received from the server.";
  static const String sendTimeout =
      "Failed to send request. Please check your internet connection.";
  static const String cancel = "Request was cancelled.";
  static const String connectionError =
      "Unable to connect to the server. Please check your network.";
  static const String m = "An unknown error has occurred.";
}
