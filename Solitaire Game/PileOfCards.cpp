#include"PileOfCards.h"
PileOfCards::PileOfCards(int size) {
	this->size = size;
	this ->top = -1;
	this->pile = new PlayingCard[this ->size];

	this->startPt.x = this->startPt.y = 0;
}

PileOfCards::~PileOfCards() {
	delete[] this->pile;
}
void PileOfCards :: Add(PlayingCard card) {
	if (!this->IsFull()) {
		if (this->top >= 0)
			this->pile[this->top].top = false;
		this->pile[++this->top] = card;
		this->pile[this->top].top = true;
	}
	else {
		cout << "Pile is full" << endl;
		cout << "No extra card can be added!" << endl;
	}
}
PlayingCard PileOfCards::Remove() { // return type clash for <0
	if ((this->top < 0)) {
			cout << "Pile is empty" << endl;
			return PlayingCard(0,0);
	}
	if (top - 1 >= 0) {
		this->pile[top - 1].top = true;
		this->pile[top - 1].faceUp = true;

	}

	return this->pile[top--];
}

PlayingCard PileOfCards::Peek()
{
	if (this->IsEmpty())
		return PlayingCard(0, 0);
	return this->pile[top];
}
bool PileOfCards::IsEmpty() {
	return (this->top <= -1);
}
bool PileOfCards::IsFull() {
	return (this->top >= this->size-1);
}

int PileOfCards::getTop() {
	return  this->top;
}

void PileOfCards::setStartPt(int x, int y) {
	this->startPt.x = x;
	this->startPt.y = y;
}

PileOfCards::PileOfCards(const PileOfCards& poc) : pile(nullptr), top(-1), size(0) {
	*this = poc;
}
point PileOfCards::getStartPt() {
	return this->startPt;
}
PileOfCards& PileOfCards::operator=(const PileOfCards& poc) {
	if (this == &poc)
		return *this;
	delete[] this->pile;
	this->size = poc.size;
	this->top = poc.top;
	this->startPt = poc.startPt;
	this->pile = new PlayingCard[this->size];
	for (int i = 0; i < this->size; i++)
		this->pile[i] = poc.pile[i];
	return *this;
}
PlayingCard PileOfCards::viewCard(int i) {
	if (i >= 0 && i <= this->top)
		return this->pile[i];
	return PlayingCard(0, 0);
}
void PileOfCards :: emptyPileDispaly() {
	//  console functions class obj
	cfunc.SetCursorAt(this->startPt.x, this->startPt.y); // setting cursor 

	cfunc.SetColor(white, dark_green);
	for (int i = 0; i < 6; i++) {
		cfunc.SetCursorAt(this->startPt.x, this->startPt.y + i);
		for (int j = 0; j < 8;j++)
			cout << ' ';
	}
	cfunc.SetColor(white, black);
}
void PileOfCards::SimpleDisplay() { 
	// i have to provide the x nad y para to check where to print
	// or simply set through setter 
	if (!this ->IsEmpty())
		this->pile[top].display(startPt.x, startPt.y);
	else
		this->emptyPileDispaly(); 
}

void PileOfCards::CascadingDisplay(int clearHeight) {
	if (this->IsEmpty()) {
		this->emptyPileDispaly();
		cfunc.SetColor(white, black);
		for (int row = 6; row < clearHeight; row++) {
			cfunc.SetCursorAt(this->startPt.x, this->startPt.y + row);
			cout << "        ";
		}
	}
	else {
		int i = 0, cnt = this->startPt.y;
		while (i <= top) {
			this->pile[i].display(this->startPt.x, cnt);
			cnt += 2;
			i++;
		}
		cfunc.SetColor(white, black);
		for (int row = (top * 2) + 6; row < clearHeight; row++) {
			cfunc.SetCursorAt(this->startPt.x, this->startPt.y + row);
			cout << "        ";
		}
	}
}