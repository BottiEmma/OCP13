import { Component, OnInit } from '@angular/core';
import {ChatService} from "../../services/chat.service";

@Component({
  selector: 'app-chat',
  templateUrl: './chat.component.html',
  styleUrls: ['./chat.component.scss']
})
export class ChatComponent implements OnInit {

  currentView: 'user' | 'support' = 'user';
  messages: any[] = [];
  userMessage: string = '';
  supportMessage: string = '';

  constructor(private chatService: ChatService) {}

  ngOnInit() {
    this.chatService.messages$.subscribe(msg => this.messages.push(msg));
  }

  sendUser() {
    this.chatService.sendMessage({
      userId: 1,
      sender: 'Utilisateur',
      content: this.userMessage,
      timestamp: new Date().toISOString()
    });
    this.userMessage = '';
  }

  sendSupport() {
    this.chatService.sendMessage({
      userId: 2,
      sender: 'Support client',
      content: this.supportMessage,
      timestamp: new Date().toISOString()
    });
    this.supportMessage = '';
  }

}
