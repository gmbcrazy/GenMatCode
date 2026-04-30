function filteredImage = fftFilterImage(imageData, lowCutoff, highCutoff)
    % fftFilterImage - Filters an image using 2D FFT with a bandpass filter
    %
    % Syntax: filteredImage = fftFilterImage(imageData, lowCutoff, highCutoff)
    %
    % Inputs:
    %   imageData  - The input 2D image to be filtered
    %   lowCutoff  - The low-frequency cutoff for the bandpass filter
    %   highCutoff - The high-frequency cutoff for the bandpass filter
    %
    % Outputs:
    %   filteredImage - The filtered image
    
    % Perform 2D FFT
    fftImage = fft2(imageData);
    
    % Shift the zero-frequency component to the center
    fftShifted = fftshift(fftImage);
    
    % Get the size of the image
    [M, N] = size(fftShifted);
    
    % Create a meshgrid for frequency domain filtering
    [x, y] = meshgrid(1:N, 1:M);
    centerX = N/2;
    centerY = M/2;
    radius = sqrt((x - centerX).^2 + (y - centerY).^2);
    
    % Create the bandpass filter
    bandpassFilter = (radius > lowCutoff) & (radius < highCutoff);
    
    % Apply the filter in the frequency domain
    filteredFFT = fftShifted .* bandpassFilter;
    
    % Inverse FFT to get the filtered image
    filteredImage = ifft2(ifftshift(filteredFFT));
    filteredImage = real(filteredImage); % Take the real part
    
    % Display the original and filtered images for comparison
    % figure;
    % subplot(1, 2, 1);
    % imshow(imageData, []);
    % title('Original Image');
    % 
    % subplot(1, 2, 2);
    % imshow(filteredImage, []);
    % title('Filtered Image (2D FFT)');
end
