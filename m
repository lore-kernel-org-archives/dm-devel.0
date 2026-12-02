Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243117;
	b=OTnyJt8c30ceq8gKcLssTMakYkpL4rfCJgXd3ZOIgiBzbAvbYued6tRag1q0oroLOMZn
	 H1yeid5XQrZsIPE4UFQSs8kb73utHSTQFIFDte3YwGvm3Jgbz+lgJ8AU8eioBhczJKpuC
	 2zh93HsqLFsyvUjHbEREBYZE3v5gg1Acs8PhlE33R4oq99Ggm5ebd+NZzsN/cOiebKTLT
	 Oc95le7FL9X27t8sOtH1Irq93KTNtrQTczHfRO+6y6CwNE7N1bEVhKJtuDpL/V6YGzT2D
	 nu1+d7Lk7GWYEBmu1+86X/A2ZmJXMtjkeL8qgi0y8y2h5LAFaUYSmmjZAOglmMEPnyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lu7+8WxC4123gONk2bUYnZglb4xWp1cBnkB05mSW6Qo=;
	b=ecgAG5EelLreXyqptRoVCY/fUSMz8NhlfTTQUja/0GzH+r1l8uhMLxbu9/3DjKJ7oVsb
	 RB40Q2FMINDWvC4eVAM2y5iCBPr/Ir7jPqTwg571kSOIrDJfO56beaPGrbylAlQq183VU
	 iIWJP80ipVAp4//Mx9qqhoUAlD80mMMxd7KBgaXgv+vSvz9lN5Cq2PNTqG+qLuALGnFvC
	 kQAIb3T9VUPWyT3JhXvcOO8E/Ix0NJGW6K0gR1XT5/EA5byRjCgKYa42CD5EBJ0FXfAg+
	 Z6Sah6MGK3uLBXOgUnOqaNN26I516wJ4UaG48lfHZfN02geQRkd8Q0M9kiM5GLRNckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT3Z7PU3;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4405606A32D
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 20:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4405606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT3Z7PU3
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so18213050a12.3
        for <dm-devel@lists.linux.dev>; Wed, 02 Dec 2026 12:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243115; x=1796847915; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lu7+8WxC4123gONk2bUYnZglb4xWp1cBnkB05mSW6Qo=;
        b=eT3Z7PU3oPZEQ2TvPkfxOYjuePxjG5L3aWhiqx4rdpE5/R+LUesTzkc8v6ulSxoDLJ
         Ei3oDxatgq/dDq3DrNWxdekt+uglngJ6OJpll0SglZwHxS7HNlRgur0Nmd9e6eyY+Fn7
         v+bOyI/BQcUtRaFtczDwe4gHYZ8KelP+1eoltN2JKSgTCGNNt2pNRYzxBUrFKlAZacv0
         M5i6GIzi2jWp2yEFDuvm1a0lNoj0F5n0gQ//imxM8pmoURtA3cn+tYFwRpKXi/le/nbu
         dFB5rzcSlySONrb3kgsioVRCHPzWd/9ytK55RPlw9VtxFzlSAJuFlydzHv78oPY2zPw2
         6mHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243115; x=1796847915;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu7+8WxC4123gONk2bUYnZglb4xWp1cBnkB05mSW6Qo=;
        b=ljcfG+UiXf9AHgU1dCgz4W99aGtYZq5lR5yYa81NSyABAWdVP3c0n03AdOW/c+3RsL
         o4wBxz8DGC6uisfM7+JSdna9DKILjwXSpTCYEIXRfLXEh6x4yjHIcLL4HysgzmomOykW
         qUOxd2MGxZ7+NsPLoSYvEaWvABMUeI45VOtl+awlG2JCNfbbD7n8AiGB4e1xm+IgKpbf
         a0a2qajDClOf22RbMaU84hOWZvUn0eXNHD2szRZYjHNnzeGm8VPAmTNfuXF96VjUO0Tk
         Js2QEkJQSAkLTAZqTLXN2lvesUQWa0QQZPYi1MdDcE8Z6iTRL4j2rMEExrceMtMSrNP4
         v+2Q==
X-Gm-Message-State: APuU4Z+ZhWA3z7/ldJWsc53PLOp8QDrHk7eeh0Tg9+9efVSRGrC9NYxF
	k6l2z9sV4KcnFEPn2BKxUL+M4G10bJYnlaZ4QQBq0SUD7dgBd/f8KVKKT9rDRw==
X-Gm-Gg: AZFdTZcewsGVd2G8rg8gXiFYKb2T4mJaA93ZsCd7slc9f16F5H8f/ah3tm3j5bvp4ai
	sRxuyLoU6IwAbMRfiTjoMfz5H/hPmBmBfNB/5WeYqCHyELm3gYvHULv3eyyOe+JTpf4Tx48i6Jh
	LYj6JNuExgxm4AwsZoaFF1LNcen4YmN8diDIHtf5gnY0rZxMOz1feF7f2n/n/nHXgo1tEumCwTn
	uUsud3GS3m2p3GrSYrRkR+scggTckkvk5fSqxsqBKElXNYb2xN1mcqSxazpij7meuoA2nAEssyP
	zui2Msz1DMzkukAUenWnk/8JG63gKw6wPcMYc2UpoCyGF3ZYNqc03lbea49cCfAlyiSCTOYLbyz
	CnJEf5gltYpU1OxF+L8i2bfganOVrUcBzGorcYlZG3+a5NAE68jCShdF2albMMGyAg9gzTu5vF+
	ZxXNTykO3R5rQ60MRhreU+HEhrU0nuCP4rwdMLTJRKqPLNiztmYwCpEms+GPWvmkvVKoZMNfZqq
	Vd09t7fzEdflZfbCnOPRh9/QWJD5VOBpdUl7cYmVkiocr9Iee5D1KODsPivmZWcydqcNhT9xhs5
	2nY9slYn6Ikgf6UXBDAn0f60G53mOsBOdETanzdkcakdhJJCepVxjZdmE/e0f+euddrLkKnr38R
	csA==
X-Received: by 2002:a05:6402:1815:b0:6ba:201b:ca31 with SMTP id 4fb4d7f45d1cf-6ba37c76a45mr23549988a12.6.1796243115177;
        Wed, 02 Dec 2026 12:25:15 -0800 (PST)
Received: from localhost.localdomain (87-205-122-125.dynamic.inetia.pl. [87.205.122.125])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cc257sm15758547a12.13.2026.12.02.12.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:25:14 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: dm-devel@lists.linux.dev
Cc: mpatocka@redhat.com,
	snitzer@kernel.org,
	agk@redhat.com,
	bmarzins@redhat.com,
	dlemoal@kernel.org,
	hare@kernel.org,
	hare@suse.de,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] dm zoned: keep polling for idle reclaim after a reclaim pass
Date: Wed,  2 Dec 2026 21:25:13 +0100
Message-ID: <20261202202513.664519-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128182503.1466284-1-illofspeed@gmail.com>
References: <20261128182503.1466284-1-illofspeed@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please hold the "[PATCH v8] dm zoned: keep polling for idle reclaim after a
reclaim pass" patch. I found a write amplification problem that it allows,
and I am working on a new version.

With the idle poll always armed, the idle rule of dmz_should_reclaim()
(mainline: the target has been idle for DMZ_IDLE_PERIOD, 10 seconds, and
has random zones) keeps starting reclaim passes. By my reading of the
code, a chunk with a buffer zone is then merged about 10 seconds after
the last I/O to the target, which copies the chunk's valid data (up to
256 MiB); I did not trace individual merges. A workload that writes
small amounts periodically therefore keeps causing chunk-sized rewrites
while it is otherwise idle. My v8 tests wrote bursts and then checked
that the zones drained while idle; they did not include periodic small
writes.

I saw it with a Synology DSM guest (a NAS operating system) running a
5-disk RAID6 that had three single-device dm-zoned targets as members,
each on an emulated host-managed disk (zloop, 62 random zones of
256 MiB). The module was built from the v7.0 dm-zoned sources and run on
a 7.0.14-30-pve kernel. It carried four local patches (the two v7 fixes, a
version of the idle polling patch from the earlier series that re-arms
the poll at the end of every pass, and a check that idle reclaim needs a
random or cache zone holding data) and the v8 hunk. I did not run v8
alone on this workload.

During an 8-minute window (493 s) with the guest idle and all random
zones already free:
- each target received about 0.23 MiB from the guest;
- each backing disk was written 6,131 to 6,643 MiB (about 12.4 to 13.5
  MiB/s), or about 26,000 to 28,000 times the data written to the
  target. That write volume equals about 24 to 26 full-zone copies in 8
  minutes.

The stock module of the same kernel on the same disks, idle for 472 s:
- each target received 2.6 to 3.2 MiB;
- each backing disk was written 2.8 to 3.3 MiB (write amplification
  1.02 to 1.04).

During three guest reboots the write amplification on the backing disks,
from the reboot command until the web UI was up, was 22.7 to 47.1 times
with the polling module (22.7 to 31.1 times for the second and third
reboots alone; the first started 91 s after a write burst with 7 to 8
random zones still in use). The time from the reboot command to the web
UI was 342 to 414 s with the polling module. One reboot with the stock
module gave 1.01 to 1.02 and 301 s. The stock module did not drain the
random zones at idle (43 of 62 stayed free); the polling module did (62
of 62), at that price. In a later run, the first boot after the stock
module was loaded, with 38 of 62 random zones free, gave 10.2 to 17.1.

I have tested one candidate change since then: at idle, merge a chunk
only if it has been quiet for 600 s and fewer than 60 % of the random
zones are free. In a steady idle hour on the same setup it did no merges
(write amplification 1.00). But the guest's own boot writes lowered the
free random zones from 38 of 62 (61 %) to 35 to 37 of 62 (56 to 60 %),
below that threshold, and the following reboot windows still merged
chunks (7 of 9 target windows, the first one included; write
amplification up to about 7 on a target, 256 MiB per merge). This
candidate therefore does not solve the reboot case. I am not proposing a
fix yet. I will follow up when a version has been tested against guest
reboots as well as periodic small writes.

I used LLM coding assistants for the test harnesses, the analysis of the
results and the draft of this message. I reviewed the results and I am
responsible for this message.

Thanks,
Kyrylo
