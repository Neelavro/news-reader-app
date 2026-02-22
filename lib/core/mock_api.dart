

class ApiServiceProvider{

  Future<T> get<T>()async{
    print("SUCCESSFULLY mocked the GET api");
    T response = [
      {
        "id": 1,
        "title": "Bangladesh Wins ICC Champions Trophy 2025",
        "description": "In a stunning upset, Bangladesh defeated India in the final to claim their first-ever ICC Champions Trophy title, sending the nation into celebration.",
        "imagePath": "assets/icc.png",
        "bookMark": true,
      },
      {
        "id": 2,
        "title": "Flutter 4.0 Released with Impeller by Default",
        "description": "Google officially released Flutter 4.0, making the Impeller rendering engine the default on all platforms, delivering smoother animations and faster startup times.",
        "imagePath": null,
        "bookMark": false,
      },
      {
        "id": 3,
        "title": "Dhaka Ranks Among Top 10 Fastest Growing Tech Cities",
        "description": "A new global report places Dhaka in the top 10 fastest growing tech hubs, driven by a surge in startup funding and a booming freelance economy.",
        "imagePath": null,
        "bookMark": false,
      },
      {
        "id": 4,
        "title": "OpenAI Launches GPT-5 with Real-Time Reasoning",
        "description": "OpenAI unveiled GPT-5, featuring real-time reasoning capabilities and a context window of 2 million tokens, marking a major leap in AI performance.",
        "imagePath": 'assets/openai.jpeg',
        "bookMark": true,
      },
      {
        "id": 5,
        "title": "Bangladesh Economy Grows 7.2% in FY2025",
        "description": "The Bangladesh Bureau of Statistics reported a GDP growth rate of 7.2% for fiscal year 2025, buoyed by strong garment exports and remittance inflows.",
        "imagePath": null,
        "bookMark": false,
      },
      {
        "id": 6,
        "title": "SpaceX Successfully Lands Starship on the Moon",
        "description": "SpaceX made history as Starship completed its first crewed lunar landing, carrying four NASA astronauts as part of the Artemis IV mission.",
        "imagePath": "assets/spacex.png",
        "bookMark": false,
      },
    ] as T;
    return response;
  }

  Future<T> post<T>(T response)async{
    print("SUCCESSFULLY mocked the POST api");
    return response;
  }
  Future<T> update<T>(int id,T response)async{
    print("SUCCESSFULLY mocked the UPDATE api");
    return response;
  }

}