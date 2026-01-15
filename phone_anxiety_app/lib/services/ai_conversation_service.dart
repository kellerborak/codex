import 'dart:math';

class ConversationTurn {
  final String speaker; // 'user' or 'ai'
  final String text;
  final DateTime timestamp;

  ConversationTurn({
    required this.speaker,
    required this.text,
    required this.timestamp,
  });
}

class AIConversationService {
  final Random _random = Random();

  // Simulate AI responses for different call scenarios
  Future<String> generateResponse(
    String scenario,
    String userInput,
    List<ConversationTurn> conversationHistory,
  ) async {
    // In a production app, this would call an actual AI API
    // For this demo, we'll use predefined responses with some variation

    await Future.delayed(const Duration(milliseconds: 500));

    return _getContextualResponse(scenario, userInput, conversationHistory);
  }

  String _getContextualResponse(
    String scenario,
    String userInput,
    List<ConversationTurn> history,
  ) {
    final turnNumber = history.where((t) => t.speaker == 'user').length;

    switch (scenario.toLowerCase()) {
      case 'restaurant order':
        return _restaurantResponse(userInput, turnNumber);
      case 'doctor appointment':
        return _doctorResponse(userInput, turnNumber);
      case 'customer service':
        return _customerServiceResponse(userInput, turnNumber);
      case 'salon appointment':
        return _salonResponse(userInput, turnNumber);
      default:
        return _genericResponse(userInput, turnNumber);
    }
  }

  String _restaurantResponse(String input, int turn) {
    final responses = [
      [
        "Thank you for calling Joe's Pizza! How can I help you today?",
        "Good afternoon, this is Maria's Restaurant. What can I do for you?",
        "Hi! Thanks for calling. Are you looking to dine in or order takeout?",
      ],
      [
        "Sure! What would you like to order?",
        "Great! What can I get for you today?",
        "Perfect! Let me take your order.",
      ],
      [
        "Got it! Anything else?",
        "Okay, I've got that down. Would you like to add anything else?",
        "Perfect! Is there anything else you'd like?",
      ],
      [
        "Your total is \$24.50. It'll be ready in about 20-25 minutes.",
        "That'll be \$18.75, and we'll have it ready in 15 minutes.",
        "Alright, your total is \$32.00. Should be ready in about 20 minutes.",
      ],
      [
        "Great! We'll see you soon. Thank you!",
        "Perfect! See you in a bit!",
        "Wonderful! Your order will be ready when you arrive. Thanks!",
      ],
    ];

    if (turn < responses.length) {
      return responses[turn][_random.nextInt(responses[turn].length)];
    }
    return "Is there anything else I can help you with?";
  }

  String _doctorResponse(String input, int turn) {
    final responses = [
      [
        "Good morning, this is Dr. Smith's office. How may I help you?",
        "Thank you for calling. How can I assist you today?",
        "Hello, you've reached the medical office. What can I do for you?",
      ],
      [
        "Of course! Are you a current patient or is this your first visit?",
        "I'd be happy to help with that. Have you been here before?",
        "Sure! Let me check our schedule. Are you an existing patient?",
      ],
      [
        "Great! What days work best for you?",
        "Perfect. What's your availability like?",
        "Okay! When would you prefer to come in?",
      ],
      [
        "We have an opening next Tuesday at 2:30 PM. Does that work?",
        "I have Wednesday at 10:00 AM or Thursday at 3:00 PM available.",
        "Let's see... I can fit you in on Monday at 11:15 AM or Friday at 1:00 PM.",
      ],
      [
        "Perfect! You're all set. We'll see you then!",
        "Great! I've got you scheduled. See you soon!",
        "Wonderful! Your appointment is confirmed. Have a great day!",
      ],
    ];

    if (turn < responses.length) {
      return responses[turn][_random.nextInt(responses[turn].length)];
    }
    return "Is there anything else you need?";
  }

  String _customerServiceResponse(String input, int turn) {
    final responses = [
      [
        "Thank you for calling customer service. My name is Alex. How can I help you today?",
        "Good afternoon, this is customer support. How may I assist you?",
        "Hello! Thanks for reaching out. What seems to be the issue?",
      ],
      [
        "I'm sorry to hear that. Let me look into this for you.",
        "I understand your concern. Let me see what I can find out.",
        "Thank you for explaining. I'll do my best to help resolve this.",
      ],
      [
        "I see. Can you tell me what steps you've already tried?",
        "Okay, and have you attempted any troubleshooting on your end?",
        "Got it. What have you done so far to address this?",
      ],
      [
        "Thank you for that information. Let me check a few options for you.",
        "I appreciate your patience. Let me see what solutions we have available.",
        "Okay, based on what you've told me, here are your options...",
      ],
      [
        "You're welcome! Is there anything else I can help with today?",
        "Happy to help! Feel free to call back if you need anything else.",
        "Glad I could assist! Have a great rest of your day!",
      ],
    ];

    if (turn < responses.length) {
      return responses[turn][_random.nextInt(responses[turn].length)];
    }
    return "Is there anything else I can help you with?";
  }

  String _salonResponse(String input, int turn) {
    final responses = [
      [
        "Hi! Thank you for calling Bella Salon. How can I help you?",
        "Good morning! This is Style Studio. What can I do for you today?",
        "Hello! Thanks for calling. Are you looking to book an appointment?",
      ],
      [
        "Absolutely! What service are you interested in?",
        "Great! What are you looking to get done?",
        "Perfect! Which service would you like to book?",
      ],
      [
        "Wonderful! What day were you thinking?",
        "Sure thing! When would you like to come in?",
        "Okay! What's your preferred date?",
      ],
      [
        "Let me check... I have 10:00 AM, 2:00 PM, or 4:30 PM available.",
        "We have openings at 11:00 AM and 3:00 PM. Which works better?",
        "I can fit you in at 9:30 AM or 1:00 PM. Your preference?",
      ],
      [
        "Perfect! You're all booked. See you then!",
        "Great! Looking forward to seeing you!",
        "Wonderful! We'll see you at your appointment. Have a great day!",
      ],
    ];

    if (turn < responses.length) {
      return responses[turn][_random.nextInt(responses[turn].length)];
    }
    return "Anything else I can help with?";
  }

  String _genericResponse(String input, int turn) {
    final greetings = [
      "Hello! How can I help you today?",
      "Hi there! What can I do for you?",
      "Good day! How may I assist you?",
    ];

    final acknowledgments = [
      "I understand. Let me help you with that.",
      "Okay, I see what you're saying.",
      "Got it. I'll do my best to assist.",
    ];

    final closings = [
      "Is there anything else you need?",
      "Can I help you with anything else?",
      "Do you have any other questions?",
    ];

    if (turn == 0) {
      return greetings[_random.nextInt(greetings.length)];
    } else if (turn < 4) {
      return acknowledgments[_random.nextInt(acknowledgments.length)];
    } else {
      return closings[_random.nextInt(closings.length)];
    }
  }

  // Get suggested user responses for guidance
  List<String> getSuggestedResponses(String scenario, int turnNumber) {
    switch (scenario.toLowerCase()) {
      case 'restaurant order':
        return _getRestaurantSuggestions(turnNumber);
      case 'doctor appointment':
        return _getDoctorSuggestions(turnNumber);
      case 'customer service':
        return _getCustomerServiceSuggestions(turnNumber);
      default:
        return _getGenericSuggestions(turnNumber);
    }
  }

  List<String> _getRestaurantSuggestions(int turn) {
    final suggestions = [
      ["Hi, I'd like to place an order for pickup."],
      ["I'd like to order a large pizza and a salad."],
      ["No, that's everything, thank you."],
      ["I'll pay when I pick it up."],
      ["Thanks, see you soon!"],
    ];
    return turn < suggestions.length ? suggestions[turn] : ["Thank you!"];
  }

  List<String> _getDoctorSuggestions(int turn) {
    final suggestions = [
      ["Hi, I'd like to schedule an appointment."],
      ["I'm an existing patient."],
      ["I'm available Tuesday through Thursday afternoons."],
      ["Tuesday at 2:30 works perfectly!"],
      ["Thank you so much!"],
    ];
    return turn < suggestions.length ? suggestions[turn] : ["Thank you!"];
  }

  List<String> _getCustomerServiceSuggestions(int turn) {
    final suggestions = [
      ["Hi, I'm having an issue with my recent order."],
      ["The item I received doesn't match what I ordered."],
      ["I've checked the order confirmation and taken photos."],
      ["I'd like a replacement if possible."],
      ["Thank you for your help!"],
    ];
    return turn < suggestions.length ? suggestions[turn] : ["Thank you!"];
  }

  List<String> _getGenericSuggestions(int turn) {
    return [
      "I appreciate your help.",
      "That sounds good.",
      "Yes, please.",
      "Thank you!",
    ];
  }
}
