// FireBase
import 'package:firebase_ai/firebase_ai.dart';


class AIModel 
{
 static GenerativeModel modelGemini = 
 FirebaseAI.googleAI().generativeModel
 (
  model : "gemini-3.8-flash",
  systemInstruction : 
  Content.system
  (
   "You Are Friendly ChatBot , Assist Accurately And Clearly"
  )
 );
}