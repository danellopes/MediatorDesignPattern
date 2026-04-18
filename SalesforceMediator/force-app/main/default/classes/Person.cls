public class Person {
    public String name;
    public ChatRoom room;
    private List<String> chatLog = new List<String>();

    public Person(String name)
    {
        this.name = name;
    }

    public void say(string message)
    {
        this.room.broadcast(this.name, message);
    }

    public void privateMessage(String who, String message)
    {
        this.room.message(this.name, who, message);
    }

    public void receive(String sender, String message)
    {
        String s = sender + ': ' + message;
        chatLog.add(s);
        System.debug('[' + this.name + '\'s chat session] ' + s);
    }
}