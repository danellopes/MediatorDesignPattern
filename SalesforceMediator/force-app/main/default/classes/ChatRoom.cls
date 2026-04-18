public class ChatRoom {
    private List<Person> people = new List<Person>();
    
    public void join(Person p)
    {
        String joinMsg = p.name + ' joins the chat';
        broadcast('room', joinMsg);
        p.room = this;
        people.add(p);
    }

    public void broadcast(String source, String message)
    {
        for(Person p : this.people)
        {
            if(p.name != source)
            {
                p.receive(source, message);
            }
        }
    }

    public void message(String source, String destination, String message)
    {
        Person p = findPerson(destination);
        if(p != null)
        {
            p.receive(source, message);
        }
    }

    private Person findPerson(String search)
    {
        for(Person p : this.people)
        {
            if(p.name == search) return p;
        }

        return null;
    }
}