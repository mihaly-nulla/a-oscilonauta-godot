extends Node

class_name GenerativeComunicationSystem
@export var prompt : String
@onready var NPCData = $NPCData
var http_request_node : HTTPRequest
#https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash-latest:generateContent
@export var EXTERNAL_MODEL_ID : String
@export var EXTERNAL_MODEL_URL : String
const USER_API = "AIzaSyCph0mH91ZGl0KhDOvpOGiwP_BAMbMlFF4"

var API_URL : String
var headers
var path = "res://assets/scripts/general_systems/generative_npc_system/atlas_info/rules.txt"

var response

func _on_request_completed(results, response_code, headers, body):
	var json = JSON.parse_string(body.get_string_from_utf8())
	var candidate = json["candidates"][0]
	var parts = candidate["content"]["parts"]
	response = parts[0]["text"]
	Dialogic.VAR.GENERATIVE_ATLAS.response = response

func create_message(player_message) -> String:
	var pre_prompt : String = "Contextualizando o seu papel:\n"
	for key in NPCData.data:
		var key_value = NPCData.data.get(key).data_list
		for content in key_value:
			pre_prompt += content
		pre_prompt += "\n"
	
	pre_prompt+= "Aqui está a fala do jogador:\n" + player_message
	return pre_prompt

func send_request(player_message):
	var message = create_message(player_message)
	var payload = {
		"contents": [
			{
				"parts": [
					{
						"text": message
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
	Dialogic.signal_event.connect(_on_atlas_prompt)
	
func _input(event):
	if event.is_action_pressed("speak_atlas"):
		if(Dialogic.current_timeline == null):
			Dialogic.start("atlas_menu")
			Pause.paused = true

func _on_atlas_prompt(argument : String):
	if argument != "quit":
		send_request(Dialogic.VAR.GENERATIVE_ATLAS.prompt)
	else:
		Pause.paused = false
	
	
