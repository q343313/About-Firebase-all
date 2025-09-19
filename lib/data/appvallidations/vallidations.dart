




class AppVallidations {


  static passwordvallidation(String password){
    if(password == null || password.isEmpty){
      return "Please enter password";
    }
    else if(password.length < 6){
      return "Please enter lenghty password";
    }
    return null;
  }


  static emailvallidation(String email){
    final RegExp strictEmailRegex = RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    if(email == null || email.isEmpty){
      return "Please enter email";
    }else if (!strictEmailRegex.hasMatch(email)){
      return "Please enter vallid email";
    }
    return null;
  }

  static usernamevallidaiton(String username){
    if(username == null || username.isEmpty){
      return "please enter username";
    }else if(username.length > 20){
      return "username is always less than 20 letter";
    }
    return null;
  }

  static userbiovallidaiton(String username){
    if(username == null || username.isEmpty){
      return "please enter username";
    }else if(username.length > 100){
      return "username is always less than 20 letter";
    }
    return null;
  }

}