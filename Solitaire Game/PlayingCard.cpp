#include"PlayingCard.h"
#include<iostream>
using namespace std;
PlayingCard::PlayingCard(int rank, int suit) {
	rank = abs(rank) % 14;
	this->rank = rank;
	while (suit < 0 || suit > 3) {
		int temp;
		cout << "Enter valid value for card suit (0 to 3)" << endl;
		cin >> temp;
		suit = temp;
	}
	this->suit = suit;
	if (suit == 0 || suit == 1)
		this->color = 'r';
	else
		this->color = 'b';

	this->faceUp = true;
	this->top = true;
}
void PlayingCard::display(int x, int y) {
    cfunc.SetCursorAt(x, y); 

    char logo = 0; 
    if (this->suit == 0)      // diamond
        logo = char(4);
    else if (this->suit == 1) // heart
        logo = char(3);
    else if (this->suit == 2) // spade
        logo = char(6);
    else if (this->suit == 3) // club
        logo = char(5);

    int temp; 
    if (this->suit == 0 || this->suit == 1)
        temp = ConsoleColor::red;
    else
        temp = ConsoleColor::black;

    // 1. FACE DOWN 
    if (!this->faceUp) {
        cfunc.SetColor(ConsoleColor::white, ConsoleColor::red);
        for (int i = 0; i < 6; i++) {
            cfunc.SetCursorAt(x, y + i);
            if (!this->top && i == 1) {
                cfunc.SetColor(ConsoleColor::gray, ConsoleColor::red);
                cout << "________";
                break; 
            }
            else {
                cout << "        "; 
            }
        }
    }
    // 2. FACE UP & NOT AT TOP 
    else if (this->faceUp && !this->top) {
        cfunc.SetColor(temp, ConsoleColor::white);

        if (this->rank == 10) {
            cout << "10" << logo << "     "; // 2 + 1 + 5 = 8 chars
        }
        else {
            if (this->rank == 1)       cout << 'A';
            else if (this->rank == 11) cout << 'J';
            else if (this->rank == 12) cout << 'Q';
            else if (this->rank == 13) cout << 'K';
            else                       cout << this->rank;

            cout << logo << "      "; // 1 + 1 + 6 = 8 chars
        }

        cfunc.SetCursorAt(x, y + 1);
        cfunc.SetColor(ConsoleColor::gray, ConsoleColor::white);
        cout << "________";
    }
    // 3. FACE UP & AT TOP 
    else if (this->faceUp && this->top) {
        cfunc.SetColor(temp, ConsoleColor::white);

        for (int i = 0; i < 6; i++) { // 6 * 8   
            cfunc.SetCursorAt(x, y + i);
            for (int j = 0; j < 8; j++) {
                if (this->rank == 10) {
                    if ((i == 0 && j == 0) || (i == 5 && j == 5)) {
                        cout << "10";
                        j++; 
                    }
                    else if ((i == 0 && j == 2) || (i == 5 && j == 7)) {
                        cout << logo;
                    }
                    else {
                        cout << ' ';
                    }
                }
                else {
                    if ((i == 0 && j == 0) || (i == 5 && j == 6)) {
                        if (this->rank == 1)       cout << 'A';
                        else if (this->rank == 11) cout << 'J';
                        else if (this->rank == 12) cout << 'Q';
                        else if (this->rank == 13) cout << 'K';
                        else                       cout << this->rank;
                    }
                    else if ((i == 0 && j == 1) || (i == 5 && j == 7)) {
                        cout << logo;
                    }
                    else {
                        cout << ' ';
                    }
                }
            }
        }
    }

    cfunc.SetColor(ConsoleColor::white, ConsoleColor::black);
}

bool PlayingCard::isFaceUp() {
	return this->faceUp;
}
void PlayingCard::setFaceUp(bool face) {
	this->faceUp = face;
}
bool PlayingCard::isTop() {
	return this->top;
}
void PlayingCard::setTop(bool top ) {
	this->top = top;
}
int PlayingCard::getSuit()const  {
	return this->suit;
}
int PlayingCard::getRank()const {
	return this->rank;
}
char PlayingCard::getColor()const {
	return this->color;
}