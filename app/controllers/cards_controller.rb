class CardsController < ApplicationController
    
    def index
      @cards = Current.session.user.cards
      owned_types = Current.session.user.cards.pluck(:card_type)
      @available_types = Card::TYPES - owned_types
    end

    def new
      @card = Card.new

      owned_types = Current.session.user.cards.pluck(:card_type)
      @available_types = Card::TYPES - owned_types
    end

    def create
      @card = Current.session.user.cards.new(card_params)
      if @card.save
        redirect_to cards_path, notice: "Card Created Successfully."
      else            
        redirect_to cards_path, alert: "Error Creating Card."
      end
    end

    def destroy
      @card = Current.session.user.cards.find(params[:id])
      if @card.destroy
        redirect_to cards_path, notice: "Card Deleted Successfully."
      else
        redirect_to cards_path, alert: "Error Deleting Card."
      end
    end

    private
    def card_params
        params.expect(card: %i[ card_type number])
    end
end
