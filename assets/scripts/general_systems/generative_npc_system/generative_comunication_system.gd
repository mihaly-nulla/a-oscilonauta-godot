extends Node

@export var prompt : String

var http_request_node : HTTPRequest
#https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash-latest:generateContent
@export var EXTERNAL_MODEL_ID : String
@export var EXTERNAL_MODEL_URL : String
const USER_API = "AIzaSyCph0mH91ZGl0KhDOvpOGiwP_BAMbMlFF4"

var API_URL : String
var headers

var context = []

func _on_request_completed(results, response_code, headers, body):
	var json = JSON.parse_string(body.get_string_from_utf8())
	print(json)

func create_message(player_message):
	context.append(
		{
			"role": "user",
			"content": player_message
		}
	)
func send_request(player_message):
	var payload = {
		"contents": [
			{
				"parts": [
					{
						"text": player_message
					}
				]
			}
		]
	}
	
	var payload_json = JSON.stringify(payload)
	
	http_request_node.request(API_URL, headers, HTTPClient.METHOD_POST, payload_json)

	
func _ready():
	API_URL = EXTERNAL_MODEL_URL + EXTERNAL_MODEL_ID + ":generateContent?key=" + USER_API
	
	headers = [
		"Content-Type: application/json"
	]
	
	http_request_node = $HTTPRequest
	http_request_node.request_completed.connect(_on_request_completed)
	
	
func _input(event):
	if event.is_action("speak_atlas_test"):
		send_request(prompt)
func _process(delta):
	pass
