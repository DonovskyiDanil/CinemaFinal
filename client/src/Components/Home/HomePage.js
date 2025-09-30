import { Paper } from '@mui/material';
import { Box } from '@mui/system';
import React from 'react';
import Carousel from 'react-material-ui-carousel';

function HomePage() {
    const posters = [
        {
            id: 1,
            url: "https://www.kino-teatr.ru/movie/posters/big/0/2/177520.jpg"
        },
        {
            id: 2,
            url: "https://cs10.pikabu.ru/post_img/2019/09/21/6/156905340914296702.jpg"
        },
        {
            id: 3,
            url: "https://www.kino-teatr.ru/movie/posters/big/8/9/36398.jpg"
        },
        {
            id: 4,
            url: "https://www.kino-teatr.ru/movie/posters/big/4/5/96754.jpg"
        }
    ];

    return (
        <Carousel>
            {posters.map((poster) => (
                <Box
                    key={poster.id}
                    sx={{
                        display: 'flex',
                        justifyContent: 'center',
                        alignItems: 'center',
                        height: 500, 
                    }}
                >
                    <Paper elevation={3} sx={{ padding: 2 }}>
                        <img
                            src={poster.url}
                            alt={`Poster ${poster.id}`}
                            style={{
                                maxWidth: '110%',    
                                maxHeight: '120%',  
                                objectFit: 'contain', 
                                display: 'block'     
                            }}
                        />
                    </Paper>
                </Box>
            ))}
        </Carousel>
    );
}

export default HomePage;
