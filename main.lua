function love.load()
	padding = 20
	speed = 5

	width, height = love.graphics.getDimensions()

	w, h = 20, 40
	x1, x2 = 20, width - padding - w
	y1, y2 = padding, padding
end

function love.draw()
	love.graphics.rectangle("fill", x1, y1, w, h)
	love.graphics.rectangle("fill", x2, y2, w, h)
end

function love.update(dt)
	if love.keyboard.isDown("j", "down") and y1 <= height - padding - h then
		y1 = y1 + speed
	end

	if love.keyboard.isDown("k", "up") and y1 > padding then
		y1 = y1 - speed
	end
end
