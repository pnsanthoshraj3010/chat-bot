// Service
import 'ai_model.dart';
// FireBase
import 'package:firebase_ai/firebase_ai.dart';


class AIService
{
 // ChatSession
 static late ChatSession chat = AIModel.modelGemini.startChat();
}