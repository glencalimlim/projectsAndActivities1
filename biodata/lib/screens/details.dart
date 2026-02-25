import 'package:flutter/material.dart';

class detailsScreen extends StatelessWidget {
  const detailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue,
        title: Text("Bio",style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 40,
              ),
              Center(
                child: CircleAvatar(
                  radius: 95,
                  backgroundImage: AssetImage("assets/images/glen.jpeg"),
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                style: ButtonStyle(
                  
                  backgroundColor: WidgetStatePropertyAll<Color>(Colors.orangeAccent)
                ),
                onPressed: (){
                
              }, child: Text("View Detail",style: TextStyle(color: Colors.white),)),
              SizedBox(height: 30,),
              Text("""My name is Glen Paul Tumanan Calimlim, and I am a 21-year-old student currently taking up a Bachelor of Science in Information Technology (BSIT). I was born on January 29, 2004, and I come from a big and loving family. We are six siblings in total—five girls and I am the only boy. Growing up with five sisters has taught me patience, understanding, and respect. It has also helped me become more caring, responsible, and family-oriented.
        
        Being surrounded by strong and supportive women in my family has inspired me to always stay humble, kind, and respectful. I’ve learned to listen and communicate better, and it also motivated me to become someone they can depend on. My family is my source of strength and motivation to work hard in everything I do.
        
        I am currently pursuing BS Information Technology because I am passionate about technology and its ability to make life easier and more efficient. I’ve always been curious about how computers, programs, and systems work, and that curiosity has grown into a strong desire to learn and create. I enjoy exploring programming, database management, and app development. My dream is to become a skilled IT professional who can use technology to solve real-world problems and help others.
        
        Aside from academics, I love playing outdoor sports, especially volleyball and basketball. Sports have always been a big part of my life because they teach teamwork, discipline, and perseverance. They also help me stay active, balanced, and focused. Whether I’m playing on the court or studying in class, I always give my best effort.
        
        Another important part of my life is being an altar server, a role I have proudly held since Grade 8. Serving in the church has strengthened my faith and taught me the values of humility, service, and dedication. It has also helped me develop confidence and a deeper sense of responsibility. Being an altar server is not just a duty for me—it is a calling that allows me to serve God and my community while growing spiritually.
        
        In my free time, I enjoy learning new things that can help me improve myself every day. Whether it’s studying a new programming language, discovering a new hobby, or reading about self-development, I always look for ways to grow. I believe that life is a continuous journey of learning, and every day is an opportunity to become a better version of myself.
        
        I see myself as a person who is hardworking, goal-oriented, and kind-hearted. I believe that success doesn’t come easily—it takes effort, patience, and faith. I may face challenges along the way, but I choose to face them positively and learn from every experience.
        
        To sum it up, I am Glen Paul Tumanan Calimlim, a 21-year-old IT student, the only boy among five sisters, and a proud altar server since Grade 8. I love sports, value my family deeply, and constantly strive to learn and grow. My journey is guided by faith, determination, and the desire to improve myself every single day.""")
            ],
          ),
        ),
      ),
    );
  }
}