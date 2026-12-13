Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797141525;
	b=dwMsStasvhKzZOncw4D5HPf+SyKVorMykkNf5Qj6Mh2UgEzub1L5OvV6gfyXXA5Kye0W
	 3v4awyMRJJWQfU6/MfJix2qE8ykY2pFH5fp28+y7fFQmFJXasf8QdPZpleUI9sJOMGpTx
	 gl3I5D15QaPnc29WWLhxtuZDwSCICKzE6aQHssnOSPg0MB5nE5XuwMzpxwigl2gYg5Kpj
	 QXhbmsqBo5CPGkUJ0Xdc0GEs6tpGrvsym1DGY4TdTnKyGypR4pYTPqzySGw1FF8D5BNa6
	 33u5PE8fqqMkBFMpTywlY6SwNn9CFYmmOW2It5thFl2kjYj7hFsRv0GsAWlc9WCEmgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Rs7WXAx2aLJo04FT3wJJUZY+G6Un/L3MzlbE0Pl3qYk=;
	b=BCqooZOEmBdcft5sz/jN74XQ3VFwIDfb0+zwYH7YhdupMq/4lS+RjENPZoafKZ1I1VIZ
	 u8a06IUrP28shppGRhh8vgBD2ChK6xqE3tssWNKXijqQbr5DokYvSaZSxzXj8p5H6yXrp
	 ghTkr4afRYbsK/n/PNa57z278bVsmaYBvUl7t/QshZQ2NwM5/H5VParlvfqYe6J8cmj9J
	 Ovm17PP4E95UfPk3haHDD8DDiJy9HACF5HhKAGLatehdCl137zcWO0x+jGcvUJQ2mESP3
	 QYf+0tyFPTP3Ax/6ecgzMb+abG1f9H4hGkPradP3p3thSCMKd6aKilvD2excZSooX1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtXssDxs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA8B606A329
	for <dm-devel@lists.linux.dev>; Sun, 13 Dec 2026 05:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA8B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtXssDxs
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2525206a12.3
        for <dm-devel@lists.linux.dev>; Sat, 12 Dec 2026 21:58:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797141523; cv=none;
        d=google.com; s=arc-20260327;
        b=KQz19Frzip5+I2TFN0z/5AZKnX1wyAsUgN8ZOOvYvLMNeO039A4dK53NgM5JBW+vMn
         J1g+f4qJq1jyxZS+H1RSmOlQddBWS2dewKFYbDNJEors9C2j0crf7uYZValKhrfr7GId
         aqBmitDaEYcyP735U4ppAih1wF+9pIobCVhArqZOP9hp9Ce7ziRcpVu/yxwuAo6nf+hG
         vPNdG98sLtxnZR2e+PvG0k3YLJJfVpynjrzfP6LJqDiH/FSwjhmUhUvPBdORlWuenXJL
         akvNbIJZHbBMx2en65HhdP/BYULaXuNYalfBrRmKhelV08NtqDJGhVdmX8hxbNWYxvz0
         WiBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Rs7WXAx2aLJo04FT3wJJUZY+G6Un/L3MzlbE0Pl3qYk=;
        fh=HAmVh1ew2dxkOnq14B3nQ5ozOWRUfcRvf/GObLwPiNE=;
        b=gFaJ0IEQ3CqkwQZXZBabhwLEdB+cruxrZ+oIriexY6t9cmNSPEI/EqzSjkYZUpEyvY
         UU0nEjKN2/q9BOtPj2U8wVZ3sshGgo8IK6Ac6MG6pv8xHITdjPsbk/ZpBkOmeihI0HFW
         NQKQPyQ4s8Ps4ToOCxMREYfqXDPENB9h3gXVv2lWFRd9gkfD14ywk4jqlZSoTlCHg/Hi
         9jnEMk+CduOtbZ1h28CWydGQLFAGqJgrYDKGldDPTpGSTvZQIbU3ZH/+6aujfIGwtW4+
         kqaAUn6UbsxmPRvR6WNi5HG7NdrhNzW1Pwenh/cT0duuG3Ifje7GlJYkK+ir3M6bwUdU
         aAQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797141523; x=1797746323; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rs7WXAx2aLJo04FT3wJJUZY+G6Un/L3MzlbE0Pl3qYk=;
        b=QtXssDxsii4Z3h/LfibpPRlmHSs1E7oJaFRqZuKV2j3nE5L4NQ+cEwTR615QD5fRLQ
         ikTlYVBasTIlBq30wEzP+W4kgJmPwAQ2nP4d1sToCnTd4/NzTHyJGR4Kc0anulNh4pg8
         X0oTs7O48IEU7jQDQ2WIwBygYkIQ5SUS1ZKde+Ux9UkeXVJgSn5KEAH7g8y19Rsf4JxZ
         g58/MAof+4+NrW/HBO6y83Q6vENC8bZiD77T82DzUqSjM91mtKoqZRD+vyXMgq1kDYM3
         i/tF/ZtH12dnXbhEByXuTm5maetFy6wn/g+QhtJxkvN8Aq4zOgDLr27eZbQLn+pl0MPa
         Oi0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797141523; x=1797746323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rs7WXAx2aLJo04FT3wJJUZY+G6Un/L3MzlbE0Pl3qYk=;
        b=QriYXIsH72G+AgGfobKzPf/P+SwvukyXxIY7uYAneGu/RsGd4ePLdfVCAnHF1thcdW
         sUy9GaKGo5CWkIwsWILLCuUV+4mZkEqumvV2cJ4/kLflbzGy9zChtxB7w3QQ+t1TzzoJ
         l1fZ0AGY3YoAY3aiJ4iUfiQfg8XfyRarPid1eRxEJDbgksTF3hnCJwv1aXrrQjCeAZR3
         ii7NwGAxAbajyUhOJOr/89jUHXvPY+zES9gxWsjubACIaZvKGiTKGqqlyMOwg5YzGr8l
         hx0QuROaeoLkMahNSfqhz1Tgtup7iY9AxYYW8y5ZeVI2olT0Vy77dcmyxgIm8HyC+XYg
         17cw==
X-Forwarded-Encrypted: i=1; AL+hErHG5fvVtGbV3FCGACxIeI1tAIl6Qo8o/M9wBXYQjRjHIeOYzTdF8/XA1hvl3VzoH36bneh/tAFtWA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGZ71uoDntTn5rh4w0QgmbsmOj/NJb1dAl0bLraoUbQf8suKf4s
	ReW8xjQVoabs4++pSBIvdXOD8hWdv43+uJhjSl40HMvoRT5gLUiZYLbgsroB/Y9vx5VnUORC/ma
	psZcNqFWkx5PVA55iBDuL5B8AYHXL7cDfvGp4V8xPww==
X-Gm-Gg: AZFdTZdevEPKbDUOVgK7Utimule0R0Un4TUyF19wuUFpglQoTZVWWvN+RepsqOpArpg
	fUzacckwe3dJs4Nni7xM27hmKSuTmUC0pbQJ7oWkXFrYWdM1m50gFMoEhngzJhUHdD2yu0tFXU7
	h6yW7clXe2hkTHQOF5oqN0lcu61gnintyQFfC7ZTwFDpUSFJ20raX3ZcVZxY2+HaHfeAWUEKQNn
	rk9ShEzxDB3D23NkPzlen1WiH2DGxJp7PMoKGvzC+IeXtfA+uVDorBkkSNyr1hmn74x2Ed70g2J
	M/PZMnpHVByCK8iCVSManNli41bc3T1vhd6TUIo1ZnZ8+lE216D8tAIjq4ymA7FVuVUverJReCZ
	jpzb3OH4Oin3d5dptO2GGvc9VaOEobVyk9iiuZA==
X-Received: by 2002:a05:6402:370d:b0:6ba:128d:24c with SMTP id
 4fb4d7f45d1cf-6c36ce32f78mr1420806a12.34.1797141523220; Sat, 12 Dec 2026
 21:58:43 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213-kbug-l2324-v2-1-242c2468865b@gmail.com> <sashiko-outbox-266237@kernel.org>
In-Reply-To: <sashiko-outbox-266237@kernel.org>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Sun, 13 Dec 2026 12:58:32 +0700
X-Gm-Features: Aa3M54pF4ngP1Qe5pt-ys79cj1znrlsDcKE5-MLOD1VdWMiNGF2yAClX4Erz550
Message-ID: <CABjBT5VxmO5167hPFR=cQ1ZB4tiHe2WJskkgxosS3WwuwgRBcA@mail.gmail.com>
Subject: Re: [PATCH v2] dm cache: fix discard limits on large origins
To: sashiko-reviews@lists.linux.dev
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, Joe Thornber <ejt@redhat.com>, 
	dm-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 02:45:09 +0000, sashiko-bot@kernel.org wrote:

> Can this cap break discards for non-power-of-two cache block sizes
> when no_discard_passdown is set?

No, they do not work today either. With 96KiB cache blocks and a 40TiB
origin the unpatched kernel also has a 3GiB discard granularity, and a
whole-device blkdiscard marks no discard blocks. Above 48TiB, discard
is off. v2 changes nothing for tables where discard worked.

The cause is in bio_discard_limit(). Since e3cc28ea28b5 ("block:
refactor discard bio size limiting"), it uses round_up() and
round_down(), which need a power of two. Every granularity that is not
a power of two is affected, at any size: with 96KiB cache blocks and a
20TiB origin about half the discard blocks are marked, with or without
this patch. That is better fixed in blk-lib.c. A 3GiB discard block
fits in a bio once the rounding is right.

> Capping discard_block_size at SZ_2G >> SECTOR_SHIFT avoids this range.

It also doubles the number of discard blocks for these cache block
sizes. The largest table accepted today would then need 2^24 + 1024
discard blocks and the limit in v2 would reject it. I would rather
leave the cap as it is.

> Can allowing up to 2^24 discard blocks stall suspend and resume or
> exhaust metadata space on origins over 32 TiB?

This came up on v1 too. I measured it on v2 and answered here:
https://lore.kernel.org/all/CABjBT5X-53R+E-Ceao_xAX+mhiiMy+UCdSqiGnruPv57jd3U-g@mail.gmail.com/

In short: on v6.18 with PREEMPT_NONE and watchdog_thresh=1, a table
with 2^24 discard blocks suspends in about 1.2s and loads in about
0.6s, with no soft lockup or RCU stall report. A 1PiB origin uses 16
more metadata blocks than before.

Anh
