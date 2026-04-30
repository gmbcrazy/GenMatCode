function DB = DBIndex(samples, clusterID)
    % Calculating the Davies-Bouldin Index:
    % samples: matrix of sample points (NxM, where N is the number of points and M is the dimensionality)
    % clusterID: vector of cluster assignments for each sample (Nx1)

    % Identify unique clusters
    clusts = unique(clusterID);
    num = length(clusts);
    
    % Edge case: If there is only one cluster, return NaN
    if num == 1
        DB = nan;
        return;
    end
    
    % Initialize centroids and average within-cluster distances
    centroids = NaN(num, size(samples, 2));
    aveWithinD = zeros(num, 1);
    
    % Calculate centroids and average within-cluster distances
    for i = 1:num
        members = (clusterID == clusts(i));
        if any(members)
            centroids(i, :) = mean(samples(members, :), 1);
            aveWithinD(i) = mean(pdist2(samples(members, :), centroids(i, :)));
        end
    end
    
    % Calculate between-cluster distances
    interD = pdist(centroids, 'euclidean');
    R = zeros(num);
    
    % Calculate R values
    idx = 1;
    for i = 1:num
        for j = i + 1:num
            R(i, j) = (aveWithinD(i) + aveWithinD(j)) / interD(idx);
            idx = idx + 1;
        end
    end
    
    % Make R symmetric
    R = R + R';
    
    % Calculate RI and DB
    RI = max(R, [], 1);
    DB = mean(RI);
end
