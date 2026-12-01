patient(john).
patient(Mary).
patient(peter).
patient(Ann).
patient(James).


child(john).
adult(Mary).
elderly(peter).
pregnant(Ann).
adult(James).


has_symptom(john, fever).
has_symptom(john, vomiting).
has_symptom(Mary, headache).
has_symptom(peter, difficulty_breathing).
has_symptom(Ann, high_fever).
has_symptom(James, cough).
has_condition(john, malaria).
has_condition(Mary, headache).
has_condition(peter, breathingproblem).
has_condition(Ann, fever).
has_condition(James, flu).


high_priority(X) :-
    child(X),
    has_symptom(X, fever).
    
high_priority(X) :-
    pregnant(X),
    has_symptom(X, high_fever).
    
high_priority(X) :-
    elderly(X),
    has_symptom(X, difficulty_breathing).
    
emergency(X) :-
    has_symptom(X, difficulty_breathing).
    
low_priority(X) :-
    has_condition(X, headache).
    
needs_attention(X) :-
    high_priority(X).
    
needs_attention(X) :-
    emergency(X).
