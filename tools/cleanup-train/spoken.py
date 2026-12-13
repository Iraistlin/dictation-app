"""Spoken edit requests for voice edits ("make this friendlier"). The model gets
them as "Request: ...\\n\\nText:\\n..." under the "instruct" task. TRAIN and TEST
use different wordings so the score shows it understands new phrasings."""

TRAIN = [
    ("make this friendlier", "friendly"),
    ("can you make it sound nicer", "friendly"),
    ("make it warmer", "friendly"),
    ("make this more professional", "formal"),
    ("make it sound more formal", "formal"),
    ("clean this up for work", "formal"),
    ("make it shorter", "short"),
    ("cut this down", "short"),
    ("can you trim this", "short"),
    ("make it more casual", "casual"),
    ("make it less stiff", "casual"),
    ("turn this into bullet points", "keypoints"),
    ("make this a list", "keypoints"),
    ("make it clearer", "rephrase"),
    ("fix the wording", "rephrase"),
    ("say this better", "rephrase"),
    ("make it more polite", "friendly"),
    ("tone it down a bit", "friendly"),
    ("make it sound more confident", "rephrase"),
    ("make it more direct", "short"),
    ("expand this a little", "long"),
    ("flesh this out", "long"),
    ("sum this up in a sentence", "summary"),
    ("give me the gist", "summary"),
]

TEST = [
    ("make it friendlier please", "friendly"),
    ("make this sound more professional", "formal"),
    ("shorten this", "short"),
    ("make it chill", "casual"),
    ("bullet this", "keypoints"),
    ("can you make it sound better", "rephrase"),
    ("make it longer", "long"),
    ("tldr this", "summary"),
    ("be nicer about it", "friendly"),
    ("make it more businesslike", "formal"),
]


def user_text(request, text):
    return f"Request: {request}\n\nText:\n{text}"
