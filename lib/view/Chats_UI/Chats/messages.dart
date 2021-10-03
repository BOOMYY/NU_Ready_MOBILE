import 'package:nu_ready/view/Chats_UI/User/user.dart';

class Message{
  final User sender;
  final String time;
  final String chat;
  final bool unread;

  Message({
    this.sender,this.time,this.chat,this.unread
  });
}

List<Message> chats =[

  Message(
    sender: steveRogers,
    time: '10:40 pm',
    chat: 'SAM GET BACK THE SHIELD GOD DAMN IT',
    unread: true,

  ),
  Message(
    sender: buck,
    time: '10:40 pm',
    chat: 'YOU GOTTA STOLE THE SHIELD MAN',
    unread: false,
  ),


];

List<Message> chatsME =[

  Message(
    sender: steveRogers,
    time: '10:40 pm',
    chat: 'SAM GET BACK THE SHIELD GOD DAMN IT',
    unread: true,

  ),
  Message(
    sender: currentUser,
    time: '10:40 pm',
    chat: 'IM GOING TO STOLE IT AGAIN MAN',
    unread: true,
  ),
  Message(
    sender: steveRogers,
    time: '10:40 pm',
    chat: 'SAM GET BACK THE SHIELD GOD DAMN IT',
    unread: true,

  ),
  Message(
    sender: currentUser,
    time: '10:40 pm',
    chat: 'IM GOING TO STOLE IT AGAIN MAN',
    unread: true,
  ),
  Message(
    sender: steveRogers,
    time: '10:40 pm',
    chat: 'SAM GET BACK THE SHIELD GOD DAMN IT',
    unread: true,

  ),
  Message(
    sender: currentUser,
    time: '10:40 pm',
    chat: 'IM GOING TO STOLE IT AGAIN MAN',
    unread: true,
  ),
  Message(
    sender: steveRogers,
    time: '10:40 pm',
    chat: 'SAM GET BACK THE SHIELD GOD DAMN IT',
    unread: true,

  ),
  Message(
    sender: currentUser,
    time: '10:40 pm',
    chat: 'IM GOING TO STOLE IT AGAIN MAN',
    unread: true,
  ),
  Message(
    sender: steveRogers,
    time: '10:40 pm',
    chat: 'SAM GET BACK THE SHIELD GOD DAMN IT',
    unread: true,

  ),
  Message(
    sender: currentUser,
    time: '10:40 pm',
    chat: 'IM GOING TO STOLE IT AGAIN MAN',
    unread: true,
  ),


];
