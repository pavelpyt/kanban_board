class CardsController < ApplicationController
  def new
    @card = Column.find(params[:column_id]).cards.new
  end

def create
  @card = Card.new(card_params)

  if @card.save
    redirect_to @card.column.board
  else
    render :new
  end
end

  def edit
    @card = Card.find(params[:id])
  end
def update
  @card = Card.find(params[:id])

  if @card.update(card_params)
    redirect_to @card.column.board
  else
    render :edit
  end
end

  def destroy
    @card = Card.find(params[:id])
    @card.destroy
    redirect_to @card.column.board
  end
  private

    def card_params
      params.require(:card).permit(:title, :task, :start_date, :end_date, :column_id, :category)
    end
end
