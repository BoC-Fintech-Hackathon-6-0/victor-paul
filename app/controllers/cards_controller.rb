class CardsController < ApplicationController
    
    def index
      @cards = Current.session.user.cards
    end

    def new
      @card = Card.new

      all_types = Card::TYPES

      owned_types = Current.session.user.cards.pluck(:card_type)

      @available_types = all_types - owned_types
    end

    def create
      binding.pry
      @card = Current.session.user.cards.new(card_params)
      if @card.save
          redirect_to cards_path
      else            
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
        @card = Current.session.user.cards.find(params[:id])
        @card.destroy
        redirect_to cards_path
    end

    private
    def card_params
        params.expect(card: %i[ card_type number])
    end
end
