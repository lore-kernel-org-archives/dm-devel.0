Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208889;
	b=q2R9y3PBpaL2CY6G6VZxzVul959m81wO8Eopn3O7XU4hqtCveEswC/3wY4rLWJpt5a3w
	 3tiksj1A+bQSaUmBPDcIiW/UjbFYLnX2DwytwBmzb/+sC8c3jIfLbxbSCwD4oTpAowkSz
	 qCkBTF1Wiih4qPy+LzQ8lmdMxoUhUg/7lyc6hpAHnpo/OhxRHltZs35amO8W4gPXtd71b
	 bK1JFHy8aa68L0M/XPGKx2mkBQzA0w1HK4aSwQ59JPVVWgoHXBGGZVBzbh5kd9heFsAPT
	 1YBPxvUwobA6I92YmUOmoC0NOAUNmvEOPfbjrLcGQdG4+Kj75ewfxB2TuUnOhaEbhrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
	b=two4YqUSAOtZUeXGW840GYAFeqBnhOf0EZkBkYpIILSUcEGsG5JFdVSRXxboKM7KmsQd
	 WHZ09f+b2c5pILoaF3bpHc6E9UtfZUqNJA0H0G3nw+0cP1ujk/shYwwMZL+NkcNreR1ZE
	 asX6/5T92jP6Iuc56NzJfXKvd6GvlfrwXLYMxbPSXe+Fz1tBMoTpKxCI8RPWySrHJPoTd
	 ODtDBuPZ8YkecrlEqZPuwoPu9Je4UzPvejsyqNf3cdrObN2Ud0aUoUUOzOOkGX9OdQzUQ
	 tx5sS9LPLy5/ECOwsXrokLl8pxiasq/0XVYCf/imTknnENAFbuAWHPK9Am69hl+URPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukMuDLZw;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA074606A329
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA074606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukMuDLZw
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd8b2b817fdso711066a12.3
        for <dm-devel@lists.linux.dev>; Wed, 02 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208888; x=1796813688; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=ukMuDLZwejgseg3SxvneWeLfANTVjhsegJRn3+VtZGnDZLgQuJ9/qP2NcJXV6sqeiO
         vJNq6tD2GFjYFW4CZ93VnN5GPB4EzsUWzHzE5XXqz04Q60/bzpUeHKtvd9KZFIrmhJwd
         WEBvDM9U+9CmBNo/Do9RsZvSVTiR3SqFzpILlJgVtPI1QUZEzi0YhqMUNqyRG69JZd6C
         OLB1jeEb7EmPj0mfqKjbGSXKGXEQ/YATP0GkEV8rVCij9pCp93iq64ZuI/pz1GB5zmKT
         Z25WpOiREO09Lpv/Qrp0ZepIrn61IzfFli0x0YPqEGsUEkBSQ2lNWhT8a1Uoxsd9kx8+
         8QYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208888; x=1796813688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=VRx83bTrikPMuj8YyNht58b2YRf+CgLEN5ufCx5zVjL5kHT4zCPxWA2tAweVfc2e4X
         0Zk6pAdUdASxLKc9cvtOAZ07pekr3D1rIPtXLoGsEqw2sWe0avJhP2cvxGQ+9w0o21t7
         g/7acAkHZQHmeW/P1DeECFUVblyXjT+NJgwFoHEzMETraN6spk4UQTO67YThYi1shO+4
         R1zSqzh1YOJ02erWWG7ndQGAhBaLg68yAF9qRhy0TGjxnXPwxwfBqG+BtNqYD1626Gyo
         KZRYbsduqot9shcysmx4/rYdvUetr4ynm5P89ubJXbNETa+XiPqUzXcyNEDqeyPHrnMd
         qk4w==
X-Forwarded-Encrypted: i=1; AL+hErF5nw4zXZXs1YZTeEmlOQSPRWJ4pzXfOkp/soTG8JNEqzCp18TzjDhmixFY6rRXr8mXnYlQb0mjZQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/0Pba7Vk/xIUstOGtk/EyMmj6w98k+qmYXiTZyG1k2UgLqTdiI
	OAEpZdFmYH1R2ckySfGbx8rEZnMu2jTbzg9U6DmEEuLhlI7xFs/2joc+
X-Gm-Gg: AZFdTZerGBqnKOYPAV5wKoPaOLj53HeJ6SqR3em+qRIRa1SC8hI3zrep8af6+QUM5SG
	eKvrjWAQPt6t8CLnQ+XprCi4piujEQO7mP8olDfgIlliAvxbdE59oosFUZc34kYUOF11QVHsi6e
	UVUEeTj/hVyZOYd0O0DrGPhrKbsXkUNiBgpfpIdvwOKIN6ZmByLMhDt4GtWg6iqtamDjs1wHlQz
	4VzyJ5XYrLNDSbgpOJQY4Qf6riXw/aTR63yGLpbEwuqoefBCY3r8Z+tjzFYTygj/ry02oW1Jz1W
	Ue3ntrCuReQNfhRJN2DYE1rrA9FR0THtxr0+KYaricX6/dZldTdRQ97zo6ILfMuzOEzo1SCNQed
	Qr/+mvJwvTC76uAcZvls106+H0KIOGTPDEGVkyMMRcuMGqRhkoC7GSXzRgWiGgtw3z9DMTvcdKU
	q4D1sOzCZa8QOJqLo3/TG6B2t0AOLOAg2XtsFxzjEUbfkF/eXMOsIrtZiygK8XQGOZSK1g7v7Lb
	Z5wuxBGzA/HelQOEnb+QiBwkHK6yc3r+zkAxlViIpbw6iRlXumUapFIhIN6TGI7ZjAAEvXc3emK
	0AZ/NBICyWcovCKKwNmDqJq19GuVQuwy4dU2AAVYDSbOfJsjYw==
X-Received: by 2002:a05:6a00:198d:b0:8a0:8822:e6b1 with SMTP id d2e1a72fcca58-8c87b9cf815mr62425573b3a.3.1796208887887;
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1483288b3a.46.2026.12.02.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Wed,  2 Dec 2026 10:54:43 +0000
Message-ID: <20261202105443.403-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202091517.367-1-junzheyu1@gmail.com>
References: <20261202091517.367-1-junzheyu1@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello,

Adding the stable and regression tracking lists because the same reproducer also crashes on 6.6.163, 6.1.193, 5.15.226, and 5.10.275.

The reproducer does not crash on 6.12.119, 6.18.65, or 7.4-rc5. Please assess whether a fix or backport is needed for the affected stable/LTS branches.

The original report and reproducer are in the parent message.

Thanks,
Yu Junzhe
