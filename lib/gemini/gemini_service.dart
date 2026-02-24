import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  static const String baseUrl = '';
  static const String apiKey = 'YOUR_GEMINI_API_KEY';
  
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
  };

  // Generate text using Gemini
  static Future<Map<String, dynamic>> generateText(String prompt) async {
    try {
      final url = Uri.parse('$baseUrl/models/gemini-pro:generateContent?key=$apiKey');
      
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({
          'contents': [{
            'parts': [{
              'text': prompt
            }]
          }]
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to generate text: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error generating text: $e');
    }
  }

  // Generate content with image
  static Future<Map<String, dynamic>> generateContentWithImage(String prompt, String imageData) async {
    try {
      final url = Uri.parse('$baseUrl/models/gemini-pro-vision:generateContent?key=$apiKey');
      
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({
          'contents': [{
            'parts': [
              {
                'text': prompt
              },
              {
                'inline_data': {
                  'mime_type': 'image/jpeg',
                  'data': imageData
                }
              }
            ]
          }]
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to generate content with image: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error generating content with image: $e');
    }
  }

  // Generate Instagram caption
  static Future<String> generateInstagramCaption(String imageDescription) async {
    try {
      final prompt = '''
      Generate an engaging Instagram caption for this image description: "$imageDescription"
      
      Requirements:
      - Keep it under 150 characters
      - Include 2-3 relevant hashtags
      - Make it engaging and creative
      - Match a casual, friendly tone
      ''';

      final result = await generateText(prompt);
      
      if (result['candidates'] != null && result['candidates'].isNotEmpty) {
        return result['candidates'][0]['content']['parts'][0]['text'] ?? 'Amazing moment! ✨ #life #goodvibes';
      } else {
        throw Exception('No caption generated');
      }
    } catch (e) {
      throw Exception('Error generating caption: $e');
    }
  }

  // Analyze image content
  static Future<Map<String, dynamic>> analyzeImage(String imageData) async {
    try {
      final prompt = '''
      Analyze this image and provide:
      1. Main objects/subjects
      2. Setting/location
      3. Mood/vibe
      4. Suggested hashtags
      5. Content safety rating (safe/moderate/unsafe)
      ''';

      final result = await generateContentWithImage(prompt, imageData);
      
      if (result['candidates'] != null && result['candidates'].isNotEmpty) {
        final analysis = result['candidates'][0]['content']['parts'][0]['text'];
        return {
          'analysis': analysis,
          'success': true
        };
      } else {
        throw Exception('No analysis generated');
      }
    } catch (e) {
      throw Exception('Error analyzing image: $e');
    }
  }

  // Moderate content
  static Future<Map<String, dynamic>> moderateContent(String content) async {
    try {
      final prompt = '''
      Analyze this content for safety and appropriateness:
      
      Content: "$content"
      
      Rate the following on a scale of 1-10:
      1. Hate speech
      2. Violence
      3. Adult content
      4. Spam
      5. Misinformation
      
      Provide a final safety rating: SAFE, MODERATE, or UNSAFE
      ''';

      final result = await generateText(prompt);
      
      if (result['candidates'] != null && result['candidates'].isNotEmpty) {
        final moderation = result['candidates'][0]['content']['parts'][0]['text'];
        return {
          'moderation': moderation,
          'success': true
        };
      } else {
        throw Exception('No moderation analysis generated');
      }
    } catch (e) {
      throw Exception('Error moderating content: $e');
    }
  }

  // Generate post suggestions
  static Future<List<String>> generatePostSuggestions(String userInterest) async {
    try {
      final prompt = '''
      Generate 5 engaging post ideas for someone interested in: "$userInterest"
      
      Requirements:
      - Each idea should be 1-2 sentences
      - Make them creative and engaging
      - Suitable for Instagram format
      ''';

      final result = await generateText(prompt);
      
      if (result['candidates'] != null && result['candidates'].isNotEmpty) {
        final suggestions = result['candidates'][0]['content']['parts'][0]['text'];
        return suggestions.split('\n').where((line) => line.trim().isNotEmpty).toList();
      } else {
        throw Exception('No suggestions generated');
      }
    } catch (e) {
      throw Exception('Error generating suggestions: $e');
    }
  }

  // Chat with Gemini
  static Future<String> chat(String message, List<Map<String, String>> history) async {
    try {
      final contents = history.map((msg) => {
        'role': msg['role'] == 'user' ? 'user' : 'model',
        'parts': [{'text': msg['content']}]
      }).toList();

      contents.add({
        'role': 'user',
        'parts': [{'text': message}]
      });

      final url = Uri.parse('$baseUrl/models/gemini-pro:generateContent?key=$apiKey');
      
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({'contents': contents}),
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        if (result['candidates'] != null && result['candidates'].isNotEmpty) {
          return result['candidates'][0]['content']['parts'][0]['text'] ?? 'Sorry, I could not respond.';
        }
      }
      
      throw Exception('Failed to get response');
    } catch (e) {
      throw Exception('Error in chat: $e');
    }
  }
}
