Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917276;
	b=Y6EwhIOtlatWJ8BkOXK8LSqLQ/oWD6auBymcwtpVv7jWzBCQMnQNdbjyo8+0Qld5H3ca
	 07a4K2f2pamZcG44aFrwkxtOi5LvaWm9ZZ/09LKMqv0lMUdAGEOWw7mPgyVb5IcAOt+id
	 n1IaXgd+lUxA3GVg2eTTsTktumTZTTmaOdQVnUUfl7eFGyVmowLMB8O1fgmOBWd8opnsA
	 uEEyUu36C8uWWMvLlxJSnfjI4Fdrwweuz0ER8WS4ar0eGGeV7j3gA6aKZsTSYh0hR1qDA
	 9zG+kKq0SXw7eER29Piouhc3VBvc9k32BMzZ536XFbnD8jbSr/1rMrRvpupAlm2A4pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=ZG/IyTpOWazZVAisRSdOkQXccLSza947cz1IoWL60ZQ=;
	b=JyJhNV1nFAz0Y/v8nLnuzPZNKNS9y2dGNm17Ac8gETctzx+UvAymTxR0xieoFFlUxq5b
	 I2vnAvzwyKUxFkB0PKbBTMYuRQ3TpWA96/tcizAdmtpArWOZT6KkKwCCY4B5KvK6BgNqv
	 0YFb9Xfgi64AGKF4ga7cqJaj6OEIMa+rfB+nB2luNjk3SpTbilcYzYIhA+3Q5zb/n5lG5
	 8nqLqtwVPvsPkwBkdNOOuP5jpBDtHvdEYMYYoRJFJnUfBFaC6RmKnsDzjzK7piy8J/Vcf
	 b1ekUQcx7UTNlFTXAlsV0MS+NzNyr83o1Fkdf5ZbmdunK8GtmgezYYKqiVSxYOC+GYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bf5bUMkl;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4E8606A329
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4E8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bf5bUMkl
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so4363677eec.0
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796917275; x=1797522075; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZG/IyTpOWazZVAisRSdOkQXccLSza947cz1IoWL60ZQ=;
        b=bf5bUMklx9SGqpR2hU6aXkYF3zT4fD3v12EsqhpheEMJkfV7qe7ncl0xY5zC21Hr49
         0gmyg+tFuum15M5hXczwrkFuYjU1nLlmSTtRUpWLzp8IGgQAET9DruoHXmOgPmo226jS
         kuE+9LCRb+beUJQVf9dGq5Js5SDSMXoWAIdTDL5WdkwEMavd/TVNJGNnc/XHs2oBV2yY
         crsk6tperClSUp7BMrRjpxnTgMvrMSIYFRDuhia2m+XRswp6d+mthTIvHQaJgLnE8e+Z
         aV5HvFmfBaGY4XhZuhPPxR1kyIk7GfxLtqPLvMEcX1OfKXh9WbuT69SUAn+JSgdnsgGF
         aB9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917275; x=1797522075;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZG/IyTpOWazZVAisRSdOkQXccLSza947cz1IoWL60ZQ=;
        b=ow+P6YPa5x3xIhUCSyXmfkadhZAxMEmX+CqCRz0A13dU13zYN6lm9sW5bbqmTp8nTt
         f+SJk1vgL1cErwQJuwMCawG/9DHanzmx2pZieiqJ4gFIRusnhEIMZSXQ2AgfRmLAG6ll
         gyA95c6Xsh1sOM7whoVcaFBasd9ey4KnJR6QvTFHHbfmxiUDSXIKNLgvUgAvGUPrSVxZ
         91avQUdWQQQW2HOI1EKZ7FkqTFAVffzq/uBuYPIGLz0j3eE+d+f0XIKzRw9PlZnDLFwa
         YfWeo4ZHv//GTRYp2yON1GqIdLgbYnJ7KWMzsjEVNnC7YSRby5lEPRgS0mbpif1JKkJI
         m00w==
X-Forwarded-Encrypted: i=1; AL+hErE7M1149HYoswAuh6hbiwPz3svOkqOcDnVKqcCYw9f+op3fvNWtxXQpkpyhvqnBBIgsJODe9VvLEA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFCCut1hg/DhisexWGC3sUf3DgTULQlhwieXV+qFg4GdHihpQGQ
	FhH8Wc2KEmBZyXO1pApUOHxG9XOGeOmD89OftZ36ztEaX9USlHZWuIIRmkRWUdQM/ahzrTLsfBZ
	Adyzhc98=
X-Gm-Gg: AZFdTZe1niKVf+K1GbiXsQwGlSc9W4Oj8vXsqZm3ZSNkP8UNfxM529UIvn5nCnFmEfu
	YUNzmmW5He5MJ5hD2rOpKCJDP2JVPJmULzd2KYF1c30xRhZn3/U04JcKr3YWXcVuUd0rk6ODy+M
	Zr7Cecy/7DtxItqfqTGCjdOcHR7YKc6d2MFZiGJ3nhESkkAWCQkDtJBWoEbfQwvzhBaHKzTCEpF
	8U4z/1IprevTqFU4VGWhs9hpj06+pA8/hAvXgQ6o2EEj66mXR7Z/MmJ9KzIrzj2pz+Z3V5id2py
	TnTS2tdFa5m+8rREHZQv0I0sbXB1x9RiA1g/J75J0aTDy3cfGD4mnumGkLDy/iUBTrauKYTWp4Q
	7dFlu2Vxmx3qstv11h1n7Ma38N3bhHvaG/qj2cPRLW+97YAtV4msFRJFLagHPQUR+/TAzyXE015
	Pq7sljWNsqFSLRcU0WE8u7ZIYsSiely1/28OU733noVCbUSt0yMQ8ujwfRWYUJtHHFsvC09XdX9
	7ubi261D1CUKRHluqrP767K66e0FqIb8qjbNHsAhO+DL9D+I7uFY1WkElpuU0GnTbtJJZbB0Sva
	DssIx+LS+dYYp5OHRk7ermE5TG3FZ5KCYSQ9ErRQOZx6/PvfYL6WNzZN3J26LUdYBwi1AXAmW/t
	tnG5mcW3YX5OGI4YOWh7lSjqWC5ojOaqmBAOnT7bVF+4o9Lys9ibCOWbLhRn+jD6OYk9rQw==
X-Received: by 2002:a05:7300:fe49:b0:387:4975:eb1a with SMTP id 5a478bee46e88-389bc542b1fmr6188707eec.29.1796917274972;
        Thu, 10 Dec 2026 07:41:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm40756459eec.3.2026.12.10.07.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:41:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Alexander Ivanov <alexander.ivanov@virtuozzo.com>
Cc: Christoph Hellwig <hch@lst.de>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>, linux-block@vger.kernel.org, 
 dm-devel@lists.linux.dev
In-Reply-To: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
References: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
Subject: Re: [PATCH] block: fix segment count of a gapped discard on a
 single-range queue
Message-Id: <179691727426.31811.11040839455784439784.b4-ty@b4>
Date: Thu, 10 Dec 2026 08:41:14 -0700
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Tue, 08 Dec 2026 13:34:28 +0100, Alexander Ivanov wrote:
> blk_recalc_rq_segments() returns 1 for a discard or secure erase request
> whenever the queue takes a single discard range. That is right for a
> request merged on such a queue: there discard bios merge only when they
> are contiguous.
> 
> A request-based dm device, such as dm-multipath, can move a request to
> a queue with other limits. It inherits max_discard_segments from its
> origin, so on nvme or virtio-blk discard bios with gaps merge into one
> request.
> 
> [...]

Applied, thanks!

[1/1] block: fix segment count of a gapped discard on a single-range queue
      commit: 2b61605ba14012a4735a4f9f29e904e174381c93

Best regards,
-- 
Jens Axboe



