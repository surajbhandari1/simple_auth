// api_response.dart

abstract class ApiResponse<T> {
  const ApiResponse();
}

// Initial state
class Initial<T> extends ApiResponse<T> {
  const Initial();
}

// Loading state
class Loading<T> extends ApiResponse<T> {
  const Loading();
}

// Success state
class Success<T> extends ApiResponse<T> {
  final T data;

  const Success(this.data);
}

// Error state
class Error<T> extends ApiResponse<T> {
  final String message;

  const Error(this.message);
}
