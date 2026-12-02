String mapAuthError(String code) {//ده معمول علشان لو في اخطاء او متسجل قبل كدا في ال fire base
  switch (code) {
    case 'invalid-email':
      return 'Please enter a valid email address.';

    case 'invalid-credential':
    case 'user-not-found':
    case 'wrong-password':
      return 'Email or password is incorrect.';

    case 'email-already-in-use':
      return 'This email is already registered.';

    case 'weak-password':
      return 'Password should be at least 6 characters.';

    case 'too-many-requests':
      return 'Too many attempts. Please try again later.';

    case 'network-request-failed':
      return 'Check your internet connection and try again.';

    default:
      return 'Authentication failed. Please try again.';
  }
}