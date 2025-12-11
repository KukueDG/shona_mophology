# Save this as 'fortune_grammar.py' in your folder
# Based on George Fortune's "Shona Grammatical Constructions"

SHONA_CLASS_MAP = {
    "mu": [
        {"class": "1", "meaning": "Person", "number": "Singular", "plural_prefix": "va", "priority": 1},
        {"class": "3", "meaning": "Tree/Atmospheric", "number": "Singular", "plural_prefix": "mi", "priority": 2},
        {"class": "18", "meaning": "Locative (Inside)", "number": "N/A", "plural_prefix": None, "priority": 3}
    ],
    "va": [
        {"class": "2", "meaning": "People (Plural of 1)", "number": "Plural", "singular_prefix": "mu", "priority": 1},
        {"class": "2a", "meaning": "Honorific/Respect", "number": "N/A", "singular_prefix": None, "priority": 2}
    ],
    "mi": [
        {"class": "4", "meaning": "Trees/Miscellaneous (Plural of 3)", "number": "Plural", "singular_prefix": "mu", "priority": 1}
    ],
    "chi": [
        {"class": "7", "meaning": "Object/Language/Short Person", "number": "Singular", "plural_prefix": "zvi", "priority": 1}
    ],
    "zvi": [
        {"class": "8", "meaning": "Objects (Plural of 7)", "number": "Plural", "singular_prefix": "chi", "priority": 1}
    ],
    "ma": [
        {"class": "6", "meaning": "Liquids/Plurals of Cl 5", "number": "Plural", "singular_prefix": "ri", "priority": 1}
    ],
    "ri": [
        {"class": "5", "meaning": "Large Object/Fruit", "number": "Singular", "plural_prefix": "ma", "priority": 1}
    ],
    "ru": [
        {"class": "11", "meaning": "Long/Thin Object or Abstract", "number": "Singular", "plural_prefix": "n", "priority": 1}
    ],
    "ka": [
        {"class": "12", "meaning": "Diminutive (Small)", "number": "Singular", "plural_prefix": "tu", "priority": 1}
    ],
    "tu": [
        {"class": "13", "meaning": "Diminutive (Plural of 12)", "number": "Plural", "singular_prefix": "ka", "priority": 1}
    ],
    "hu": [
        {"class": "14", "meaning": "Abstract Quality", "number": "Abstract", "plural_prefix": None, "priority": 1}
    ],
    "ku": [
        {"class": "15", "meaning": "Infinitive (To do)", "number": "N/A", "plural_prefix": None, "priority": 1},
        {"class": "17", "meaning": "Locative (At/To)", "number": "N/A", "plural_prefix": None, "priority": 2}
    ],
    "pa": [
        {"class": "16", "meaning": "Locative (At/On)", "number": "N/A", "plural_prefix": None, "priority": 1}
    ]
}

# Common stems for disambiguation
PERSON_STEMS = ["nhu", "ntu", "kuru", "rume", "fazi", "ana", "komana", "sikana"]
TREE_STEMS = ["ti", "tondo", "pani", "ndo", "sasa", "samu", "vera"]
LOCATIVE_INDICATORS = ["kati", "maoko"]  # words that are clearly locative

def analyze_morphology(prefix, stem, return_single=True):
    """
    Analyze Shona word morphology
    
    Args:
        prefix: The noun class prefix
        stem: The word stem
        return_single: If True, return only the most likely class (default)
                      If False, return all possible classes
    
    Returns:
        List of possible noun class analyses (single item if return_single=True)
    """
    prefix = prefix.lower()
    stem_lower = stem.lower()
    
    if prefix in SHONA_CLASS_MAP:
        candidates = SHONA_CLASS_MAP[prefix]
        
        if not return_single:
            return candidates
        
        # Disambiguation logic for "mu" prefix
        if prefix == "mu" and len(candidates) > 1:
            # Check if stem matches person category
            if any(stem_lower.startswith(s) or stem_lower == s for s in PERSON_STEMS):
                return [c for c in candidates if c["class"] == "1"]
            
            # Check if stem matches tree category
            if any(stem_lower.startswith(s) or stem_lower == s for s in TREE_STEMS):
                return [c for c in candidates if c["class"] == "3"]
            
            # Check for locative indicators
            if any(indicator in stem_lower for indicator in LOCATIVE_INDICATORS):
                return [c for c in candidates if c["class"] == "18"]
            
            # Default to most common (Class 1 - Person)
            return [candidates[0]]
        
        # For "ku" prefix, prefer Class 15 (infinitive) over Class 17
        if prefix == "ku" and len(candidates) > 1:
            return [candidates[0]]  # Infinitive is more common
        
        # For other prefixes with multiple options, return highest priority
        return [min(candidates, key=lambda x: x.get("priority", 99))]
    
    else:
        # Fallback for Class 1a, 5 (Zero prefix), 9 (Nasal)
        return [{"class": "Unknown (1a, 5, 9)", "meaning": "No visible prefix", 
                "number": "Singular", "plural_prefix": "Unknown", "priority": 99}]

def get_lemma(prefix, stem, analysis_list):
    """Generate the lemma (dictionary form) of the word"""
    lemmas = []
    for item in analysis_list:
        if item.get("number") == "Plural" and item.get("singular_prefix"):
            # Replace plural prefix with singular prefix
            lemmas.append(item["singular_prefix"] + stem)
        elif item.get("number") == "Singular":
            # Lemma is the word itself
            lemmas.append(prefix + stem)
        else:
            lemmas.append(prefix + stem)
    return list(set(lemmas))  # Unique lemmas

def get_plural_form(prefix, stem, analysis):
    """Generate the plural form if applicable"""
    if analysis.get("plural_prefix"):
        return analysis["plural_prefix"] + stem
    return None