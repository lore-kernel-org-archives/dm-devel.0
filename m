Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703990;
	b=h+Yk3TAA1nfeExXZ1B4AdGmjJ0sshYwB8R/VQbQf2KR+hCUdgTm1KZBOIsCShie+T72m
	 7M1TNEII1I6KeL8wUw+pGsQvvA0myzFRpzHSjJI8RSrKV4MDeznpqupFBYm3iuadjzEb5
	 Rs02EuHoFet4ObDRHgPfWXCURJd0aJ1p/CPgU6h1WhCT+HMjLuUjZFVBThSp1HrzmBn10
	 8VsNBVtzowrfTnNYKSCSTPHY8jcU4ummXkgZwy+HHgh1jQHYWWxLjzYO9Dxgz9JjIVKwv
	 URyhLSOi71Albd5HFEvCW6IBM4acwwyS5QBkExaW3XbW5nbiMp+jR3SZs1AlN1o/Few==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
	b=gsEq6p98Ucb/V0KgMEo3ptNh+KR59uwkdN25VQS7YVBhUmsRxZ37vdNKFIlONB1fOUde
	 amMs/uMPRnJNhdUJ5VAUZ4UH4deAS3D0clsPEgcXzOUMrL8vvE+wj4axXMJVPvCTNBIed
	 pzc9o9EhyHH9JsCjCMN4YbLft/EiXUj/0immmHIvCxTfkNpuHKVQdCHpnSaHcYbWh+QUf
	 QOQvHHEXinYjm8jKo9wWkXQTigwxInO9WI9xgMMbj/XHDwhTcBcIk8GBiMGKufdqEOzOv
	 DxiV+YAKxxVuWbfZub7h2A5TvW+wWe+X7BcdSbz+Aq6eQNjT9aBBh5pnW9kwLDgavxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUnSQihw;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD199606A32D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 04:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD199606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUnSQihw
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1713db53aso5477975ad.1
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 20:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703989; x=1797308789; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=QUnSQihwG2fH5aBmCm21+xiUE8HoJJcAt9h/FX+4TR1tJoVjcsZUEMoPthOB78A+o9
         cKi0BuEvAOryY2KNvHVe61ORJFeTsuraKFNMTULMAnrRvRavOUMfgkWUzcoYXqglv5fs
         kaNXlvcGK9RL+ndPLQR2oSYrMHA8Tat8n1NNKhvDyjWAjqRrLK+ZHIlHXzbgragAzjPU
         OQFxTl1UAv6rKo8l7PUBxpoOAPJhaLpmnEvZVzFuhjfXpNQM1Z06wT5cqravlJapIg+N
         gylbHP7+hN1IDtuhos3QZJUtvplUI0p07IRf7HeKl1wjzB9vDw2RK9QhafCGUKBVX2Iy
         ++NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703989; x=1797308789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=hpx/NrCuGzID0fCmoQT/Jj1Bijtr/JLnrOBmB+cyfpQXLzzls+1zBveAMRf35lNXCj
         6WukfGxK4igh/dNYoCE99sb8WksZsTSs6JR4k3FrSYqCw5CD1lHFlMoVL5wFdINkttwu
         HnJvnLc1HUsW6+AhtGwyknhVePh70kBJa5VDNeGYo4tVUya71zWg5PP8tbsnoycuQKGJ
         wWIeQVL3VBynRKPjKOzMf7HTUbBQk1IpfnXyhGETfKhMsnD6timeT1HJqPHUJx+VOwMd
         /Q//wpGdtlc8p3Eqdf/DLRtbRQk2IcEdkmxALzSaKybbi4NZYlSqekUW/Yrfg+z0jRoT
         uoxA==
X-Forwarded-Encrypted: i=1; AL+hErG/I5+d+hj2wbR+a660Ew1WMiRp/rYk8WZgNgVxsdM34f/OSMfo6/ByTgKK5oPeTxXTl1YvWKBpMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkmT70f15SLjspUAoOBunw+qG+l9x3GV3QXRH5UsZlOu73tWHk
	UO+pKaBxXSg/ocEGL2OliV7N9e9RsZEFdGm+ZZnps6GGDGh8RcJOARcr
X-Gm-Gg: AZFdTZcja5IqNqT01pR2nj/iyi8oOqOFW+Pt8GGxyhv+ebsP+3kboNWHw8etvzZMk8L
	WL5kgYSHmOhlBocTUEahmUsTkgdYnVePlAUJKawbI0yWNEFQZKogheOta4F2k8b+215qZ0s2tyl
	s5umlV4fQVTw+H4z0RTeD7vYRuuhZIjiZTp1IL8mdWnGoG2ajGgM0ONr+gRwg9gkjLxRAxp1bSd
	DMGyHw/tW4/TCLIoEfpW1yt1ELTCUGeJ5uYoSiTV/jj2v1iQCVwi4ICTzT9U0t2EPqrmS/fRz0h
	cVFqTeX/yYydtHli2u66Ot6OlgaowGubFIE5R/aMDquKgGIaphAMZZHNr8f/EjTZFVXBYQxHuk7
	klZbU/VUumI6OC6jnuBOrWZaZH55dWoc/djokb5yJda+c7cxRxpmoOHJ7Ap9tVcU/TtYG4icC+2
	h2RzFA0FoU6vhAivPwAWV2dZod61WF/hFMMA4K3EmxGGtagc/83x7vSA6pHmujDQduQP8E/Xd8D
	fcUV3XCCdJUSNU1oWVbg1V4no1AS+m1NqEK1vLCRpqHOsjL1Ao1wt7VD0N5bRYuEOTbfVrhbPTU
	A2omJ4fRDnRsqriaJRruzZC7bAaOjEWB6NPfvY0TYiDooT4D2w==
X-Received: by 2002:a17:903:1b06:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f1e8457076mr157082775ad.4.1796703988994;
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm59883535ad.11.2026.12.07.20.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Jens Axboe <axboe@kernel.dk>,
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
Date: Tue,  8 Dec 2026 04:26:24 +0000
Message-ID: <20261208042624.439-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
References: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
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

Hello Thorsten,

This is not a regression introduced during 6.6.y, so a bisect inside
that branch would not find an introducing commit. The same reproducer
also crashes 6.1.193, 5.15.226, and 5.10.275. I agree the 5.x branches
are EOL.

The faulting source is already in the v6.6 tag. block/blk-mq.c calls
req->q->integrity.profile->complete_fn() for a successful REQ_INTEGRITY
read and does not test the profile pointer. drivers/md/dm-crypt.c
sets on_disk_tag_size from integrity:<bytes>:none and
dm_crypt_integrity_io_alloc() calls bio_integrity_alloc() whenever that
field is non-zero. crypt_integrity_ctr(), which requires an underlying
integrity profile, runs only for AEAD or an integrity IV, so "none" on
a loop device never takes it. Loop does not register a profile.

What makes 6.12 and later not crash is mainline, not a 6.6 stable
commit:

6a6c56130aaa ("dm-crypt: support for per-sector NVMe metadata", v6.11)
attaches the integrity payload only when tuple_size is non-zero.
integrity:N:none stores the size in used_tag_size and leaves tuple_size
at 0 unless crypt_integrity_ctr() copies it from an underlying profile.
A loop queue has none, so the read is no longer tagged REQ_INTEGRITY.

e9f5f44ad372 ("block: remove the blk_integrity_profile structure",
v6.11) removes the complete_fn pointer this oops dereferences.

6.6 and 6.1 still have the original NULL dereference. I did not bisect
6.6.y because that call and the integrity:none path are present at v6.6.

Thanks,
Yu Junzhe
