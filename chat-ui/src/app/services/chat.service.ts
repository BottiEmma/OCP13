import { Injectable } from '@angular/core';
import {Client, IMessage} from "@stomp/stompjs";
import {Subject} from "rxjs";
import SockJS from 'sockjs-client';



@Injectable({
  providedIn: 'root'
})
export class ChatService {
  private client: Client;
  private messageSubject = new Subject<any>();
  public messages$ = this.messageSubject.asObservable();

  constructor() {
    this.client = new Client({
      webSocketFactory: () => new SockJS('http://localhost:8080/chat'),
      debug: () => {},
      onConnect: () => {
        console.log('STOMP connected');
        this.client.subscribe('/topic/messages', (msg: IMessage) => {
          this.messageSubject.next(JSON.parse(msg.body));
        });
      }
    });
    this.client.activate();
  }

  sendMessage(message: any) {
    if (!this.client || !this.client.connected) {
      console.error('STOMP client not connected');
      return;
    }
    this.client.publish({ destination: '/app/send', body: JSON.stringify(message) });
  }
}
