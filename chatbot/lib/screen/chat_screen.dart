import 'package:flutter/material.dart';
// Widget
import '../widget/chat_bubble.dart';
// Util
import '../util/constant/app_constant.dart';
// Logic
import '../logic/chat_logic.dart';


class ChatScreen extends StatefulWidget 
{
 const ChatScreen({super.key});

 @override
 State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> 
{
 @override
 Widget build(BuildContext context) 
 {
  return
  Scaffold
  (
   // AppBar
   appBar : 
   AppBar
   (
    backgroundColor : ColorConstant.grey , 
    title : 
    Text
    (
     InformationConstant.appName,
     style : 
     TextStyle
     (
      fontFamily : "American Captain",
      fontSize : 50,
      color : ColorConstant.teal
     ),
    )
   ),

   // Body
   body : ChatBubble(),

   // BottomNavigationBar
   bottomNavigationBar : 
   Padding
   (
    padding : SpaceConstant.borderSpace,
    child : 
    Row
    (
     children : 
     [
      Expanded
      (
       child : 
       TextField
       (
        controller : ChatLogic.messageController,
        decoration : 
        InputDecoration
        (
         enabledBorder : 
         OutlineInputBorder
         (
          borderRadius : BorderRadius.circular(25),
          borderSide : 
          BorderSide
          (
           color : ColorConstant.teal
          ),
         ),
         focusedBorder : 
         OutlineInputBorder
         (
          borderRadius : BorderRadius.circular(25),
          borderSide : 
          BorderSide
          (
           color : ColorConstant.teal
          )
         ),
         filled : true,
         fillColor : ColorConstant.grey,
         hintText : "Ask Anything...",
         hintStyle : 
         TextStyle
         (
          color : ColorConstant.dullWhite
         )
        ),
        style : 
        TextStyle
        (
         color : ColorConstant.brightWhite
        ),
       ),
      ),
      SizedBox(width : SpaceConstant.widgetSpace),
      Container
      (
       decoration : 
       BoxDecoration
       (
        shape : BoxShape.circle,
        color : ColorConstant.teal
       ),
       child : 
       IconButton
       (
        icon : 
        Icon
        (
         Icons.send_rounded, 
         color : ColorConstant.grey
        ),
        onPressed : 
        () async
        {
         await ChatLogic.sendMessage();
         setState(() {});
        },
       ),
      ),
     ],
    ),
   )
  );
 }
}