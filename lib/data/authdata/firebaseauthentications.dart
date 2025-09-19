

import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/models/usermoodmodels.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class FirebaseAuthentications{

  signupuser(String email,String password)async{
    UserCredential credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
    print("The user Email is ${credential.user!.email.toString()}");
  }

  loginuser(String email,String password)async{
    await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);

  }

  forgetpassword(String email)async{
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

  logoutuser()async{
    await FirebaseAuth.instance.signOut();
  }


  addmooddatainfirebase(UserMoodModel usermoodmodel)async{
    final firestoredatastore = FirebaseFirestore.instance.collection("mooddata");
    await firestoredatastore.add(usermoodmodel.toJson());

  }

  updatedusermooddata(String userid,UserMoodModel usermoodmodel)async{
    final userdata = FirebaseFirestore.instance.collection("mooddata");
    await userdata.doc(userid).update(usermoodmodel.toJson());
  }


  deleteuserdata(String userid)async{
    final database = FirebaseFirestore.instance.collection("mooddata");
    await database.doc(userid).delete();
  }

}