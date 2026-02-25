class Questions{
  final String questionText;
  final List<String> options;
  late int answerIndex;

  Questions({
    required this.questionText,
    required this.options,
    required this.answerIndex,
  });
}

List<Questions> appQuestions = [
  Questions(
    questionText:  "What does a trader do?", 
  options: [
      "Buys and sells assets to make a profit",
      "Only watches market",
      "Work at a bank",
      "Keeps money in savings"
  ], 
  answerIndex: 0
  ),
  Questions(
    questionText: "What does Buy Low,Sell High mean?",
    options: [
      "Buy when price rise",
      "Buy when prices drop and sell when they rise",
      "Sell when prices are low",
      "Buy expensive item"
    ],
    answerIndex: 1,
  ),
  Questions(
    questionText: "What is Stock?",
    options: [
      "A type of coin",
      "A loan from the bank",
      "a Share or piece of ownership in company",
      "A product in store"
    ],
    answerIndex: 2,
  ),
  Questions(questionText: "What is Crypto?", 
  options: [
    "Paper Money",
    "A digital currency",
    "Gold and silver",
    "A stock"
    ], 
    answerIndex: 1
    ),
    Questions(questionText: "What does Profit mean?", 
  options: [
    "Money lost",
    "Money borrowed",
    "Money earned after selling for more than the cost",
    "Free money"
    ], 
    answerIndex: 2
    ),
    Questions(questionText: "What does Loss mean in trading?", 
  options: [
    "Gaining money",
    "Borrowing money",
    "Saving money",
    "Losing money",
    ], 
    answerIndex: 3
    ),
    Questions(questionText: "What is a Broker?", 
  options: [
    "A friend who gives advice",
    "A person who makes rules",
    "A news reporter",
    "A company that helps traders buy and sell",
    ], 
    answerIndex: 3
    ),
    Questions(questionText: "What is a Chart used for trading?", 
  options: [
    "To draw pictures",
    "To count money",
    "To watch price movements",
    "To store passwords"
    ], 
    answerIndex: 2
    ),
    Questions(questionText: "What is a Bull Market?", 
  options: [
    "When prices are rising",
    "When prices are falling",
    "When no one is trading",
    "When theres is a holiday"
    ], 
    answerIndex: 0
    ),
    Questions(questionText: "What Bear Market?", 
  options: [
    "When price go up",
    "When price go down",
    "When the market closes",
    "When trades win"
    ], 
    answerIndex: 1
    ),
    Questions(questionText: "What is Forex?", 
  options: [
    "A type of stock",
    "The foreign exchanges market for currencies",
    "Crypto wallet",
    "A trading app"
    ], 
    answerIndex: 1
    ),
    Questions(questionText: "What is Bitcoin?", 
  options: [
    "A type of stock",
    "The first cryptocurrency",
    "A company",
    "A bank"
    ], 
    answerIndex: 1
    ),
    Questions(questionText: "What is a Wallet in crypto trading?", 
  options: [
    "A bank account",
    "A digital storage for cryptocurrencies",
    "A mobile app",
    "A password"
    ], 
    answerIndex: 1
    ),
    Questions(questionText: "What is Day Trading?", 
  options: [
    "Trading once a month",
    "Trading within the same day",
    "Trading only at the night",
    "Trading without the internet"
    ], 
    answerIndex: 1
    ),
     Questions(questionText: "What is an Investment?", 
  options: [
    "Spending money on wants",
    "Saving money under a pillow",
    "Putting money into something to earn profit",
    "Borrowing money"
    ], 
    answerIndex: 2
    ),
     Questions(questionText: "What is Risk in Trading?", 
  options: [
    "Chance of lossing money",
    "Guaranteed income",
    "Safety",
    "Bunos points"
    ], 
    answerIndex: 0
    ),
     Questions(questionText: "What does Sell mean?", 
  options: [
    "To keep an asset",
    "To buy more assets",
    "To give up an assets for money",
    "To save money"
    ], 
    answerIndex: 2
    ),
     Questions(questionText: "What is Price?", 
  options: [
    "A random number",
    "The profit",
    "The time of trading",
    "The cost of something",
    ], 
    answerIndex: 3
    ),
     Questions(questionText: "What is a Trend?", 
  options: [
    "A trading app",
    "A password",
    "A type of currency",
    "The direction of the market movement",
    ], 
    answerIndex: 3
    ),
    Questions(questionText: "What is the goal of trading?", 
  options: [
    "To play",
    "To earn money and learn",
    "To sleep",
    "To study",
    ], 
    answerIndex: 2
    ),
];