Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855793;
	b=JlKIO4k5qSVTYHxb5vmbONB6XBIndFEogZdEV63OPIJuC2mJzpDuoY8w1vhWfm702+Na
	 EoOJWTdxyxDCg4tSJC1OHLp2Efmp0kD7NSYmZ6k8IWcf6x02LxNGB/RcXwUcRp9YPh/Sw
	 NuwuDWoR3klbq2ykRLvoCiEP7P11TMJUbribqlqsAuW1oCBJiy+Yqd4gLhcM4gIej7XWc
	 e9NDo8KwUC8az3xhvlu1QHWp5EOs1ff0mQRgtLUk80Lw03pNHPi1pM3lzbUYLDoBFSL0q
	 rxiSMGE8p9AbSC/S/LJktnGVwMXwI6sopzouHp2f/KHjo0T4BPkNo2vTd+q0en1L8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W25hiY9Af7mI34MBC6KjL22vlb0b0ccHehA6XbaxH0E=;
	b=zq1sceyuYwGp4Zwute7vlviQy09X+49/V1LveQkjox8wqNrEEgk3L6jslpT5P73s2fNE
	 tbQgTVAjw52y1LFHGmX2eHAYR+CIQg0v/GUBKGmYZLFTPMx5szhe539eyVA0C7rKv78JY
	 N8sP+OiGVN8tKGPbh89r4z4xMNj9q8CQNmKmm1Qpcijfd5CdfRMa0L33ud9eq1To4L6xE
	 xC9bvZTyFXBuif1oV91Swgiq8UkaBTXsbC9bQaIfejxuxa+yE0oBbBtBsacSj0dts7bFI
	 SQnJ23g1deTn5Tz/WkvZFPVCXoPtxCPu39aszYKLQ+f+QDxM1KrL+6HpJAEv/ISnCAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IfkvmEyu;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADED606A31A
	for <dm-devel@lists.linux.dev>; Wed,  9 Dec 2026 22:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IfkvmEyu
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38747f42472so2341241eec.0
        for <dm-devel@lists.linux.dev>; Wed, 09 Dec 2026 14:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796855792; x=1797460592; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W25hiY9Af7mI34MBC6KjL22vlb0b0ccHehA6XbaxH0E=;
        b=IfkvmEyuYbh4X9QF4lzuZfOTYi8EzTVXDmjKPbY/NshKZfRkdG/cPc/RmhX1k1m8KS
         3WRw7AiY8ONRysaWACr38VfnW8Z8EIgo2Zv1OuF/mhW2Pek6a9eAW0g2m+kWI2ZpLroe
         /+vur6LVzlRvReMTTstvUYSWo6maiJ5SaF3weSqsJXpA6+VrKiPu8VHWhnvnIs4KecRS
         UGHRXb4k7xnJwY7SI5czd5niDHm8mNNpWTDaHoW6Lkwwc9EPHWMeP+4+ipwP2AFZ0ksn
         n46Ok6jcXPXW3+V0nXc+gHp/K4GbQWYhj9EEQkd6xOYhHhbDOU9Vlr1qQl8RFHKhJBiV
         +TqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855792; x=1797460592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W25hiY9Af7mI34MBC6KjL22vlb0b0ccHehA6XbaxH0E=;
        b=KcpdZsPY1GPspYokXB0Nlhz4kG8utGMQAIVZmy0fSwhykuYKsa8DnYXFhrIAr3tLbX
         BHLyANYjt95Ixhc2G7c/3LauGGcnbtCcbyeSPwafk4Wk2jMERcSw/AKfEq8kbDbmuZVa
         TDYMNpvv0y/1ZLvjzfWQALafPtCmQl0ZNoghwGL+ks+5zspJPZw/QDIrsz9RkhGE34w3
         tqpJkUCyEFGDDjlfjiEjbx09Bl/YIKiH+aA7C8O9GdKcDI3z4r5a//OJGzkYQqbvRIlk
         dwWgFitic9wX0SYYuC+6bLzeOnXTSrFsw9zRPdn1YF9raA+RlKotXrPH8M9J171v4eCk
         4GlQ==
X-Gm-Message-State: AB4q+uH6vk1HvE7JvGLBPcuoQGDcd957h3s0ri8tI1hL59fTdnZF6NT7
	OcS1buTJbXobVpAz4BW5WnFfl45lDPJD47wT0tXbnIBYUjBWOEVmPX5Hv3GKBJk6F9ij0itoHqZ
	lpLA3jvbp+/fmEC0gWUedYrfU2TydhTMBb2uF9LG5xXJ2tVdMHjg65qA6+2zFUYYN1VPjBIm5ST
	A0J62Fc7Z1pYaJAOVWfjBHUr5KBySAz6uEuXkJLz0ZQJOq7gY=
X-Gm-Gg: AZFdTZehIkyo9owIByLgc94gqd05OGJB5WVve3deu/9n+WPe2nzfsu/m3lok6pf7XeH
	1nSZYy6D1mTALHYXQClVnsytPfGjSeEGTBg4Ss5hFtFrnWHLHu003Y6iZCq+gW00WPwBkOSTz1c
	+8my+9NcbF7TQ9eBTcz4TzZiT8lgovh6zpbnt7oUuGG2k+tjx16Ycr582eetMLpgj5EDy4kS7Xq
	RrZcO6170nTvzjeBUcGRmWOTDH45kRvtqqGo7d4k4QVBcoVuWck1HHAI9K0JnJ18vwGiBgYon2o
	7in2az2umRZC5YXf+IlKzBcRrkMDzdBPFke/ozbgTlMXxsxcbHnxjm1O/ZnUDudWB3vNRZzNLdm
	G84h2ExC8AB5AfNc3fwmHNwhP/FWjQhT+mHyyT6lwYXpUPXGz92AS6CccdRx0wHr78VfqB1aLdz
	2Gz4dKAsedFmCfH/0dN+rt7khbkNt+VAkceqteYJmsMKNhgOw1qhm9tSFE6oFCu0ChCTPpok4qm
	6M1IPQ5x6xze52ayofs7ZlGpwxtA7qHqk1L9WyzPReSrk6Bl6sfe/k7eLJRPqbqTBql7ImBUyFb
	cAdN4gWdj0OlgPXlJvBvmrNreJbArZZCzs+/vxDyTv0uyqwsR4e992ca+d/ytEe2BxjmxpYYv0c
	2jIZrbIT2cui/Uhll4EYv6quzYtiyzCj2yNyAoZ7Ky/wjOTLrn7zFYEJLNBfWxrJB1P3ld9s2nM
	+UYgY1vj5IqAynYHo8VRDQ4lHQSw==
X-Received: by 2002:a05:7300:a145:b0:373:5561:8d06 with SMTP id 5a478bee46e88-389bc3bd6a8mr5036665eec.37.1796855791480;
        Wed, 09 Dec 2026 14:36:31 -0800 (PST)
Received: from brian--MacBookPro18.purestorage.com ([170.85.204.103])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm12308158eec.11.2026.12.09.14.36.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:36:30 -0800 (PST)
From: Brian Bunker <brian@purestorage.com>
To: dm-devel@lists.linux.dev
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	Martin Wilck <mwilck@suse.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>
Subject: [PATCH v6 0/1] multipathd: recheck WWIDs of re-added paths with the device
Date: Wed,  9 Dec 2026 14:36:20 -0800
Message-ID: <20261209223621.78026-1-brian@purestorage.com>
X-Mailer: git-send-email 2.56.0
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

During an array controller failover on an iSCSI host, multipathd
briefly put a path to one LUN into the map of another LUN, and I/O
meant for the first LUN landed on the second. See the v1 cover letter
for the full sequence.

In short: a change uevent reported the wrong WWID for one path. The
removal of the path from its map then blocked for 4.4 seconds while
the map was suspended, and the re-add used that same, by then 4.4
second old, uevent to put the path into the wrong map. The next
INQUIRY on the path, 140 ms after the re-add, returned the correct
WWID.

Changes in v6, after Martin's review of v5:

- A path whose state is still PATH_PENDING when it is re-added was
  added to the map without the WWID check, because only up paths were
  checked. Waiting for the state would stall the uevent handler, so
  the path is now left out and pp->add_when_online is set. The checker
  then checks the WWID and adds the path once it is up. Paths that are
  down are unchanged.

- The add mode enum is replaced by flags, as Martin suggested:
  ADD_PATH_LOAD_MAP and ADD_PATH_CHECK_WWID. needs_reinit stays in
  uev_update_path().

- multipath.conf(5) says that a path that isn't up yet is added once
  it comes up.

Left for follow-ups, as discussed in the v4 thread: resetting
pp->retriggers once a path has a confirmed WWID, rescanning the path
(possibly asynchronously) when its WWID changed, and a mode in which
multipathd never trusts udev for the WWID.

We've seen the problem once and haven't reproduced it. We have been
running a v1-style patch on our test initiators since then without a
recurrence, which at this rate doesn't prove much either way.

Brian Bunker (1):
  multipathd: recheck WWIDs of re-added paths with the device

 multipath/multipath.conf.5.in |  8 ++--
 multipathd/cli_handlers.c     |  2 +-
 multipathd/main.c             | 82 +++++++++++++++++++++++++++--------
 multipathd/main.h             | 13 +++++-
 4 files changed, 83 insertions(+), 22 deletions(-)

-- 
2.56.0

