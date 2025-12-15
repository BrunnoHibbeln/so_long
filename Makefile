# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: bhibbeln <bhibbeln@student.42lisboa.com    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/12/13 13:09:10 by bhibbeln          #+#    #+#              #
#    Updated: 2025/12/13 13:29:41 by bhibbeln         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME    = so_long

CC      = gcc
CFLAGS  = -Wall -Wextra -Werror

# Path to your existing minilibx folder
MLX_DIR = ./minilibx-linux

SRC     = main.c
OBJ     = $(SRC:.c=.o)

# 1. -I points to mlx.h
# 2. -L points to libmlx_Linux.a
# 3. Links mlx_Linux and required system libs (X11, Xext, math, zlib)
LINKS   = -I$(MLX_DIR) -L$(MLX_DIR) -lmlx_Linux -lXext -lX11 -lm -lz

all: $(NAME)

$(NAME): $(OBJ)
	$(CC) $(OBJ) $(LINKS) -o $(NAME)

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME)

re: fclean all