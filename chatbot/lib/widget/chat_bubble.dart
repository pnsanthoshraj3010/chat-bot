import 'package:flutter/material.dart';
// Util
import '../util/constant/app_constant.dart';
// Logic
import '../logic/chat_logic.dart';


class ChatBubble extends StatefulWidget
{
 const ChatBubble({super.key});

 @override
 State<ChatBubble> createState() => _ChatBubbleState();
}

class _ChatBubbleState extends State<ChatBubble> 
{
 @override
 Widget build(BuildContext context) 
 {
  return
  ListView.builder
  (
   itemCount : ChatLogic.messageHub.length,
   itemBuilder : 
   (context , index)
   {
    return
    Align
    (
     alignment : ChatLogic.messageHub[index]["Role"] == "User" ? Alignment.centerRight : Alignment.centerLeft,
     child : 
     Container
     (
      margin : SpaceConstant.borderSpace,
      padding : SpaceConstant.borderSpace,
      decoration : 
      BoxDecoration
      (
       shape : BoxShape.rectangle,
       borderRadius : ShapeConstant.curve,
       color : ChatLogic.messageHub[index]["Role"] == "User" ? ColorConstant.teal : ColorConstant.grey,
      ),
      child : 
      Text
      (
       ChatLogic.messageHub[index]["Message"] ?? "",
       style: 
       TextStyle
       (
        color : ColorConstant.brightWhite
       )        
      )
     )
    );
   }
  );
 }
}