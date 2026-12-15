Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303494;
	b=AhilX0Mtc3yyQt1QWEEiY6ZvqHfw/OKzqJDdbrLIBeVgfwBocPSI9ZfWrtZ9AnLUz1qg
	 Fgg4SSu/YnWnx5nhRbSfxRuC4HF+IATYevXpkofrihjy6nAT8U44gjnO96TwTnTrnBN0W
	 WZBrG3hhlrJyfSgBt+6TACFZtys1jnlQAQxAQb3nnxCsNZN5m3c8Y+iS1JtWxpC6j2P5q
	 QuearONUGOUcog21pkjA8KcOB7m6qJOwvlBpSsufKj1+5DYUlXM7i2Ac43qfExBDl5gSV
	 4TgLiWDG3Y4TaJdLG1pAA/aimHo0GZEYLtJuvQNr5ZlhB+QYaDPyMqEdi7QeQT1yZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
	b=LTGs7g4ngYCrRcD1gk0sWHa4JRF59+wamqDlN7MCpIu0jqAiUrQ8q1Pq5enfKRq8maQa
	 ttkZ9nEV3ez8l6OCVDEZ4HV9TG8S6bhk21UOGq2/knV8VcyGGi6pxG6fL4WcQCkzD+qmf
	 roN7Fy+vPw48GXbKjHeDiKa/jxWm27/0+wTjzWbfy12XM9y5NqDCzDlqB7vQztTOIG+B5
	 VaPYXO0clESKqXShhjmW9mZL8YUhCi57gIid1lHwErGV0/qIITxWBd6KpRvg6VUorE7cI
	 wcleG3ThtgpGrjtCUvbMXUbWD55uF9F/oxDRs2ucSyCMGSCITYnUH4O6usY1hGP6dtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HwHrHoRM;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA31606A32E
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 02:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA31606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HwHrHoRM
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so314756eec.1
        for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 18:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797303493; x=1797908293; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
        b=HwHrHoRMVmuRTywMaEnIAIDnEMtKAabT7TlIahWhicB9GETo+zrAH/gT0+Bf06H1Ra
         uHKd0yXGCVLGaUY2r6cj7w+cxsuXPhHbRTLmU2ByIlZp8ixyvTsulHPuVvZdYE25EhwK
         Ok8j3uflbpC+hPg63OHKFzm0w7OdNSNu3gdCe4ilQEPqGj1B5OTc41YGlCibzQj1Vt8L
         OHNXcrNYpi5cX9Iq8xJkI932wV8Ta+JBHb9BvFup0KTYC3PqM9elpbsefjfSFo0j2jFa
         l8OgKtPRDZ+l1XmndgshV93gTwXSS8cesuHJBGRmxXhrFx487mn2Ez+UJupJ6Rur3zZP
         CyUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303493; x=1797908293;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
        b=GjH7Pkc71rXtId/hvP8hB7KlWek0nJLpNRCCOI3+Poqmppemv5b3eKhWELDEKcQrCw
         BBVJYLgC4tBfF2Ix0eTwizU8sHoE3rMHVL173d09dQJooYae7mMuYHGRFtUFNWyj7+Qb
         r6v5XG+wd747LfOUC2bUAxLaa88AntZ2BEPOrxEQo4pZtGkgU4+RDJUxtHyViJRgQhHA
         PwTvnswRG+73H+OrpO+Wb9dOaL+f9DqZ1krdGECQ3W6iD3YzJ7l6oH1cew2nIM364LB0
         TL1Q7a5VkJyFgIp8eBglwgASlgK2vV+H6nPmwcdvMi7UxiC/nSLs0srmB2IsU20L/pBV
         0V9w==
X-Forwarded-Encrypted: i=1; AL+hErEUoxbptPNMPE/aw6N86EyzlQdy4igOUdX9ej9SlE7S2cUarXP6yZpeoUuVN2kz05GUiIV+lc10dw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG94j5u0u6T4c3BcqsURlfWMvpA9svITwPOBeCjZk4vXC8F2wfO
	+cqTSWBvku88srzyHHg3cXHH8vGBL0MxVxMzzYBtNqvBXymBiwE38o8qIUOU6N6ImGM=
X-Gm-Gg: AZFdTZeer694WWPVaJ1s4d6iUyYbv93bJEU2Vp1JktqHzW85yC8TNVa0kgjPmz/Hk4U
	wFkmDJ+hPowyolTw0TQ5ND47rapPvMyQiHu/jQh71ytSWjTY2XCn5qV/HPqmSQx0raw9y8s5mge
	oURxC8ELo1qlRx8Tb22XEnZx1OgjFGo6QYIBk54s/tsn1vTA641CqWg8pLryL9WIQoIftbcZ4ax
	C3L8BwtuVoZixiCrOO37bewFPMsvtl8VeDs7HelLmxxUlSbi38Wd7kjPsdLBZ9yPboS5whHqBUq
	Pqt5LOG2usW58+3EPP0zh56ZpS2co+wM5VR7P+e7Y3R2/n+T16YIPpZZ141F5pVllAK/l7Ypbr3
	1zeb/HeOB0P0zMKDVLDVM8lli19LQfq1vAs5JhtHicq77FBtd6wnI6fy0ro6bpmOVSpV6x6vN9h
	yefHa1nC5wfxV5IiHYiqYm8piR15+ejIPi88sjD71WQwIU21csISRXm8oGIJnLjmODCzhhsZDoL
	3iWKLTgpRJVwi89R025mu+ANaZaNfMm/BnCUva86IS5QOVG8TqOp8OKXc7U3j5rcbFhZNEm50iX
	aTmMOjpmadYKUDQJ/ewRiaHQ34OdMGe8Toa1QCXxhkRFUm7oejuNQE2zvFslh4WiH2TaUP1XGlY
	p6DRDSoIE4p88v0GMDzty+zwcihKNGqwfOyH/RUAYfxzdjrjvIw==
X-Received: by 2002:a05:7300:a54c:b0:36f:4981:da16 with SMTP id 5a478bee46e88-389fc962701mr9675935eec.25.1797303493007;
        Mon, 14 Dec 2026 18:58:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm1304354eec.26.2026.12.14.18.58.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:12 -0800 (PST)
Message-ID: <bb353742-4340-4b35-815b-60673ba7edae@kernel.dk>
Date: Mon, 14 Dec 2026 19:58:11 -0700
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] block: warn about and reject a sub-sector discard
 granularity
To: tongzhiwei <tongzhiwei@cmss.chinamobile.com>,
 Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>
Cc: Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>,
 Christoph Hellwig <hch@infradead.org>, dm-devel@lists.linux.dev,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
From: Jens Axboe <axboe@kernel.dk>
Content-Language: en-US
In-Reply-To: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 7:52 PM, tongzhiwei wrote:
> NOTE: this commit is reviewed and worked by LLM and human.
> 
> NOTE: verified statically only (git apply, checkpatch.pl on top of
> v7.4-rc6); not built or runtime tested.

Ask your LLM (or tell it, rather) what a good commit message looks like.
Both in terms of this kind of stuff, which clearly belongs below the
'---' line, and also in being concise in the commit message.

-- 
Jens Axboe
