% Constant parameters:
g = 9.81;                                  %gravity (m/s^2)

%Inputs
m = 200;                                   %vehicle mass (kg)
w = m*g;                                   %vehicle weight (N)
wb = 1.525;                                %wheelbase (m)
tw = 1.525 * .75;                          %trackwidth (m)
cgLengthF = wb/2;                          %CG distance from front (m)
cgH = .15;                                  %CG height from ground (m)
aXg = 0;                                   %longitudinal acceleration (gs)
aYg = 2;                                   %lateral acceleration (gs)

% Static axle loads
wR = w * cgLengthF/wb;
wF = w - wR;
wBalanceF = wF/w * 100;
wBalanceR = wR/w * 100;


%Acceleration conversions to m/s^2
aX = aXg * g;
aY = aYg *g;

%Longitudinal weight transfer
deltaWx = (m*aX*cgH)/wb;

%Lateral weight transfer
deltaWy = (m*aY*cgH)/tw;

%Individual wheel loads
wFR = wF/2 - deltaWx/2 - deltaWy/2
wFL = wF/2 - deltaWx/2 +deltaWy/2
wRR = wR/2 + deltaWx/2 - deltaWy/2
wRL = wR/2 + deltaWx/2 +deltaWy/2

wTire = [wFR, wFL, wRR, wRL];



%Tire Positions
tirePos = [cgLengthF, tw/2, 0;               %front right
           cgLengthF, -tw/2, 0;             %front left
           -(wb-cgLengthF), tw/2, 0;        %rear right
           -(wb-cgLengthF), -tw/2, 0;];      %rear left

rWheel = 0.15;   % wheel radius [m]
wWheel = 0.08;   % wheel width [m]
nSides = 20;     % smoothness of cylinder
arrowScale = 0.005;

figure
grid on
hold on
axis equal
xlabel('X (m)'), ylabel('Y (m)'), zlabel('Z (m)')
view(3)
refLength = 1;
%%%for i = 1:length(aXg)
    
    for i = 1:4
    
        %Arrows
        x0 = tirePos(i,1);
        y0 = tirePos(i,2);
        z0 = tirePos(i,3);
        % Arrow direction (downward, scaled by load)
        dz = -(wTire(i)/max(wTire)) * refLength;
    
        % Base cylinder (aligned along Z)
        [X,Y,Z] = cylinder(rWheel, nSides);
        Z = Z * wWheel;         % set thickness
        Z = Z - wWheel/2;       % center at origin
        
        % Flatten: rotate +90° around X so axis is Y
        Xr = X;
        Yr = Z;
        Zr = -Y;
        
        % Translate to tirePos
        Xr = Xr + x0;
        Yr = Yr + y0;
        Zr = Zr + z0;
        
        % Draw cylinder
        surf(Xr, Yr, Zr, 'FaceColor','k','EdgeColor','none');
        % --- Add front and rear caps ---
        % Front cap (first row of points)
        fill3(Xr(1,:), Yr(1,:), Zr(1,:), 'w')
        % Rear cap (last row of points)
        fill3(Xr(2,:), Yr(2,:), Zr(2,:), 'w')
    
        % Plot arrows
        quiver3(x0, y0, z0, 0, 0, dz, 0, 'r','LineWidth',2,'MaxHeadSize',2);
    end