import java.util.*;

int numberOfBalls = 100;
ArrayList<Ball> balls = new ArrayList<Ball>();
int lowerRadius = 5;
int upperRadius = 50;

void setup() {
    fullScreen(P2D);
}

void draw() {
    background(0);
    if(frameCount % 10 == 0 && balls.size() < numberOfBalls)
    {
        balls.add(new Ball(random(width), random(height), random(lowerRadius, upperRadius)));
        if(frameCount > 200)
        {
            balls.remove(0);
        }
    }
    for (int i = 0; i < balls.size(); i++) {
        balls.get(i).update();
        for (int j = i + 1; j < balls.size(); j++) {
            balls.get(i).collide(balls.get(j));
        }
        balls.get(i).display();
    }
}

void mouseClicked() {
    if (mouseButton == LEFT)
    {
        balls = new ArrayList<Ball>();
    }
    else{
        for (Ball ball : balls) {
            ball.explode();
        }
    }
}


class Ball {
    PVector position;
    PVector velocity;
    float radius;
    float k = 0.001;// Spring constant
    float damping = 0.8; // Damping near the mouse
    
    int colour;
    
    Ball(float x, float y, float r) {
        position = new PVector(x, y);
        velocity = new PVector(0, 0);
        radius = r;
        // colour = int(random(1, 16));
        // switch(colour) {
        //     case 1:
        //         colour = #FF1900;
        //         break;
        //     case 2:
        //         colour = #FF8800;
        //         break;
        //     case 3:
        //         colour = #FFCC00;
        //         break;
        //     case 4:
        //         colour = #FFFA00;
        //         break;
        //     case 5:
        //         colour = #D8FF00;
        //         break;
        //     case 6:
        //         colour = #B6FF00;
        //         break;
        //     case 7:
        //         colour = #00FF2E;
        //         break;
        //     case 8:
        //         colour = #00FFA5;
        //         break;
        //     case 9:
        //         colour = #00FFE1;
        //         break;
        //     case 10:
        //         colour = #00DDFF;
        //         break;
        //     case 11:
        //         colour = #057DFF;
        //         break;
        //     case 12:
        //         colour = #9800FF;
        //         break;
        //     case 13:
        //         colour = #D400FF;
        //         break;
        //     case 14:
        //         colour = #FF00E4;
        //         break;
        //     case 15:
        //         colour = #FF008C;
        //         break;
        // }

        colour = int(random(0, 5));
        switch(colour) {
            case 0:
                colour = #FE0194;
                break;
            case 1:
                colour = #FF004D;
                break;
            case 2:
                colour = #FFEA00;
                break;
            case 3:
                colour = #00FF0D;
                break;
            case 4:
                colour = #00C8FF;
                break;
        }
    }
    
    void update() {
        // Calculate spring force
        PVector attractor = new PVector(mouseX, mouseY);
        // PVector attractor = new PVector(width/2, height/2);
        PVector force = PVector.sub(attractor, position);
        force.mult(k);
        velocity.add(force);
        float limit = 10;
        if (velocity.mag() >limit) {
            velocity.setMag(limit);
        }
        position.add(velocity);
        
        // Damping when close to the mouse
        if (PVector.dist(position, attractor) < 50) {
            velocity.mult(damping);
        }
    }
    
    void display() {
        noStroke();
        fill(colour);
        ellipse(position.x, position.y, radius * 2, radius * 2);
    }
    
    void collide(Ball other) {
        PVector dir = PVector.sub(position, other.position);
        float dist = dir.mag();
        if (dist < radius + other.radius) {
            dir.normalize();
            dir.mult((radius + other.radius - dist) * 0.5);
            position.add(dir);
            other.position.sub(dir);
            
            // Addsome elastic collision response
            PVector vDiff = PVector.sub(velocity, other.velocity);
            float damp = 0.5; // Change as needed for more/less elasticity
            velocity.sub(PVector.mult(dir, damp * vDiff.dot(dir) / dist));
            other.velocity.add(PVector.mult(dir, damp * vDiff.dot(dir) / dist));
            velocity.mult(0.99);
            other.velocity.mult(0.99);
        }
    }
    
    void explode() {
        PVector explodeDir = PVector.sub(position, new PVector(mouseX, mouseY));
        explodeDir.normalize();
        explodeDir.mult(100);  // Magnitude of explosion force
        velocity.add(explodeDir);
    }
}