#include"Deck.h"
#include<iostream>
using namespace std;
Deck::Deck() {
	this->size = 52;
	for (int i = 0; i < 52; i++) {
		int temp = (i + 1) % 13;
		if (temp == 0)
			temp = 13;
		if (i < 13)
			this->deck[i] = new PlayingCard(temp, PlayingCard::DIAMOND);
		else if (i < 26)
			this->deck[i] = new PlayingCard(temp, PlayingCard::HEART);
		else if (i < 39)
			this->deck[i] = new PlayingCard(temp, PlayingCard::SPADE);
		else
			this->deck[i] = new PlayingCard(temp, PlayingCard::CLUB);
	}
}
Deck::~Deck() {
	for (int i = 0; i < this->size; i++) {
		delete deck[i];
		deck[i] = NULL;
	}
}

PlayingCard Deck::Remove(int i) {
	PlayingCard temp(0, 0);
	if (i < 0 || i >= this->size)
		return temp;

	temp = *this->deck[i];
	delete this->deck[i];

	for (int j = i; j < this->size - 1; j++)    
		this->deck[j] = this->deck[j + 1];

	this->deck[--this->size] = NULL;
	return temp;
}

int Deck::getSize() {
	return this->size;
}
bool Deck::IsEmpty() {
	return this->size <= 0 ;
}