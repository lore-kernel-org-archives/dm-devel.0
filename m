Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798800670;
	b=ZOuOVTP86WH/y/IaDdDqgtiaNgPI3N0DB5bKFW3pSSVD9FewjaauVFaNmeyUO3226/sT
	 y5m92mwBFf0/w6kPvzdKfBKQmTiZcfueQHdDWf3R1QTB90PwDOclQZ8xMbpT/JgSnoU3t
	 rxpscwfe5ceWwovGGYZsLtFetMcQRcK2xfQXXVHg76OXga6wKsEpZlHywfJnXdxrmnRjf
	 x9NpIZ/YQVcWRBXNfoYTj1rN5/eKppYECy5d2Av1JU/mIfxn4uvu8wVlFGMhHHLvzocFH
	 Hq9K7a6U48YsHDdQRCinnNjG8SDk/c8GFlQtv07Yz3x89dkzVLT6o2ajJ4gdLOSE+fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=NvJFH9exeEpld+A/gDc+c5zifsQbOw/CxOWAvwGAVmA=;
	b=vcPfRJlvvpKXHbALEVazR0+Lj4uG1AJPuLyKE2J8+RxpQTDxi3zFaa4d65gmr6CidBQu
	 TmUaXtON4FqnzZcK+qBkaAY8ODg0SRPyUgdOOQEHgEAbHQkkaKZ78aey+xJynniszxRhc
	 Jq8dNw6qFGG0eEyQ6Lj1wMn0HbvIn/pdDTJ9yYG+B8bcCDvP63aUGcfrWg3Eohhy+R9gm
	 1MwyYWI+j+OwvB4CaCN/KNRTo/L9eIG0doqnw4zn4PhDwJ3LEvxzXFF4IbahAXtSV5oeC
	 u0nWHSJ0IHXF0NX4W6aCas6N42bW/9t3TACN5lBInO8SkZaUzswoz+jmBTWOGbrrGGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qlj9PAED;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D51E606A31F
	for <dm-devel@lists.linux.dev>; Fri,  1 Jan 2027 10:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D51E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qlj9PAED
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866a9a463b2so4718699a34.2
        for <dm-devel@lists.linux.dev>; Fri, 01 Jan 2027 02:51:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798800669; cv=none;
        d=google.com; s=arc-20260327;
        b=J5iREV+XxD425QRMhSlI/OlXPu1Q3bqaEc9k7ZhLQbRb3y6FVlsIF5W4hyh/IRToPz
         vTuQUDotuC3Dqy5TmXZA7byGvRzcO7nzWATEo+0neS5t4sD3lKyVKd4MzDq6Om7StS7H
         p6SZZEXP32U8y6TLyU1jn8TPUaT8vgN+UagMbJFnshd496+nBzbGl3orX7VfBOrwQqaT
         YSzIL7gGzVVHgPfs2Zg0PE0UGB7S00EyNuiSNXd0bD1l6TOqF14E3Zt9L1Tb689MtP2n
         xGO21oiTcaYs5yBxzh6wIidtIpU3zW5TnY2WwEGW59YrN6YYgHJ1j7nFwSAijU6jsZlX
         MMVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NvJFH9exeEpld+A/gDc+c5zifsQbOw/CxOWAvwGAVmA=;
        fh=hLL56IwW+oe9hZ/GPeW3Ukvw5GJsAqXaURrNUX8LU3U=;
        b=Rth6v16orVlFCMsaPH3faCaRkOkzUcpswM/8kENgVw2mTRqRbCHaXpEmWTm7LmlyAr
         1Ur+U7XCK94qqeDnyiP4STSHMNNIEbPfPwPZWm7ums8l226M2URqvF5h3CijbA7HV2l3
         VvNWgLx6XXH5W6u4Tgt3o5EfSuXoaRAi7fQdj3AC9ByQYUIGOV9iV+0qWrEBZLrNaDZW
         VU6LDAaVLjhV60o69BzSl4+OyAej6mzAOL1IjqI3ns2nLyge0zn9SXYAwaHMgYBUjIsd
         fehrRz9vXLPnfn67qDj8F2p8WzZF0STh5du8OHI1UzL3jX4wCnOx+fmeKBmcrzHIyd9n
         itTw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798800669; x=1799405469; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NvJFH9exeEpld+A/gDc+c5zifsQbOw/CxOWAvwGAVmA=;
        b=Qlj9PAEDVrIRnzaZNad+bADOSVZ775NoWaPmbHsQa0hwF3HgF8h6zkFSPVEny8LPq8
         Zy2xvs2MXAm2uqOxTvej9cjvUQTbvyVkvdV9F1vyjxDt5BnS1Vah/Aje0s0v0zmZzsCW
         zhy/V5umDMa0F6bcAHCrJ6KAMYrDiYwP7dVxQZJEnaGdeQ5MsJSzc622ynKIV6WiqrZI
         JP1QVd5b8rQ2+7M6iwn8fyQJZWBqifTAOJm/PuwTpbYSc2ExIUS41UifeFXU69++3FpM
         nlad5ZtZqPjYBWuxJwiU/FebeDttg5RAzvYaD5G3PnsbXdTFGr+YM8NUC1y8203UmZga
         T9mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798800669; x=1799405469;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NvJFH9exeEpld+A/gDc+c5zifsQbOw/CxOWAvwGAVmA=;
        b=bigwknYSPz5mzF+My5ya8FbASaAwMLfvVXZL46ntnQ12s63Y5v0KPwn2+an/squDNW
         zffV3jjJZITchty/yMvvdg48zZ+x6wpKLXBUNwSkEdVKVejsAWYEqdIoAnH/atBpQwol
         m69D692lHDHWZVx/cjm7Y7Bzhh4EBjd+r1a4VbSepmuQHKBNaoeqy8Jmfnr7RAzy7Kyw
         hseZuMak9ynx14LgnxPLHqS46/XxOTZboTTNQw3zsqu7QLRpoYJc1G0atX+2WucBDvF/
         TwdgOnRMhRcyqUvoknV+sXXg5Z0sOMXd/2YWdlz0lwb19aBb0lQr0zyr/jTKetPXyhpb
         cOTA==
X-Forwarded-Encrypted: i=1; AL+hErHWOdyXxJ1FF5lU2LuUu+YCFtfOWwk/BhStSnMRrZB+EY82g8RVXZ6waFDmSAmyZL7XeZak+utHDg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEAWZLG6jLk/n1lhtQai28O2ekJxWfecWDtUR10KRK3/J4rfYT7
	9dAxzsOe4gFPkEAdhkt4oo4UI2IGPnxfYVTL5hvpTWYyBXax+vBAceoVX0CWwSe8H7W/CqhxWhT
	ukLd5Ln2dPzDQ/+ZWw4VmGIa7OtRSQqo=
X-Gm-Gg: AZFdTZcJQGmWcuQzd1UNrkZW4WZGKkBVGNBwPuiHRkD5FZAeeXH6pYx2muntwnn+6pZ
	k4/AXvFmc6w4ea7FI/VtyH2KNnSnviJnbYlVdsy8O7tj4jKO8xPCATlkHgMmXCL3ppYJ3FS0vRD
	F7ofcfWxudbmrRNjICvsMrxMO7XWyvDGeVpxkTK77uIplOyfzL4iWLiApgQznEIyJIq0d0t87GX
	+kBU1EaLhxIf1YF/OvcVUVuwZ6ASruvA0ghXowT6W5AKxGXxAoz14zc+VVrKSkWLLOXYBw/xO/5
	iMooe7IhEWyJ6XkaodW8jr9+KCAtmBiMy8hV1sLu1jSGa8mq51yWApbW0HpouyhT2hepM3JMsn+
	A2Lbdj4YqWVGI75SHadJen6QIK/69smc5LY8JPmlahYKoPTxxNyvTqCZ5yLINvRxUsu94G7GaTR
	MSY7R4EEwV27dejYn/pms=
X-Received: by 2002:a05:6820:3383:20b0:72b:2fc8:135f with SMTP id
 006d021491bc7-73ac40f79a1mr17462747eaf.28.1798800669175; Fri, 01 Jan 2027
 02:51:09 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Marcus Lous <picasothedealer.com@gmail.com>
Date: Fri, 1 Jan 2027 13:50:58 +0300
X-Gm-Features: Aa3M54qq8UKawBUIy88pTC0ZL2MhFVsW_DKzDmSYZ81gGQwcNDiROyWDOvxpFYM
Message-ID: <CANqvuYEZBCX6zQ7E1b8-egdx4epUd+H5MsZWoaADSDecVAe2ig@mail.gmail.com>
Subject: Re: [syzbot] [dm?] WARNING in mod_delayed_work_on (3)
To: syzbot+bac178fcfc683634f829@syzkaller.appspotmail.com, 
	syzkaller-bugs@googlegroups.com, dm-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This looks fixed in mainline by commit 414d5e62cc15.

I tested it in a VM (x86_64) with these commands:

  dmsetup create t --table "0 8 zero"
  dmsetup load t --table "0 8 multipath 0 0 0 0"
  dmsetup resume t
  dmsetup remove t

v7.4, without the fix: the load succeeds and I get the same three
workqueue warnings as in the report.

f69035c81d74, with the fix: the load is rejected with "can't change
device type (old=1 vs new=2) after initial table load" and there are
no warnings.

#syz fix: dm table: don't inherit live table's type for request-based tables

Thanks,
Kirubel Yonas
