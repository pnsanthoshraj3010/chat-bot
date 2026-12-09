import 'package:flutter/material.dart';
// FireBase
import 'package:firebase_ai/firebase_ai.dart';
// Service
import '../service/ai_service/ai_service.dart';


class ChatLogic
{
 static List<Map<String , dynamic>> messageHub = [];
 static TextEditingController messageController = TextEditingController();

 static Future<void> sendMessage() async
 {
  String trimmedMessage = messageController.text.trim();

  if (trimmedMessage.isEmpty)
  {
   return;
  }
  else
  {
   messageHub.add
   (
    {
     "Role" : "User",
     "Message" : trimmedMessage
    }
   );
   messageController.clear();

   try 
   {
    GenerateContentResponse response = 
    await AIService.chat.sendMessage
    (
     Content.text(trimmedMessage),
    );
    receiveMessage(response.text ?? "---");
   } 
   catch (error) 
   {
    receiveMessage("SomeThing Went Wrong : $error");
   }
  }
 }

 static void receiveMessage(String response) 
 {
  String trimmedResponse = response.trim();

  if (trimmedResponse.isEmpty) 
  {
   return;
  }
  else
  {
   messageHub.add
   (
    {
     "Role" : "Bot",
     "Message" : trimmedResponse
    }
   );
  } 
 }
}