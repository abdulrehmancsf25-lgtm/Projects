// BCSF25M_521
#pragma once
#include"PlayingCard.h"
class PileOfCards {
private:
	PlayingCard* pile;
	ConsoleFunctions cfunc;
	int top;
	int size;
	point startPt; // discuss later
	void emptyPileDispaly();
public:
	PileOfCards(int i);
	PileOfCards(const PileOfCards& poc); // copy Ctor 
	~PileOfCards();
	PlayingCard Peek();
	PlayingCard Remove();
	void Add(PlayingCard);
	bool IsEmpty();
	bool IsFull();
	int getTop();
	void setStartPt(int x, int y); //sets startPt
	point getStartPt(); //returs startPt
	PileOfCards& operator=(const PileOfCards& poc);
	PlayingCard viewCard(int i);
	void SimpleDisplay();
	void CascadingDisplay(int clearHeight = 20);

};