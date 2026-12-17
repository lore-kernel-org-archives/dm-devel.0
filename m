Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537002;
	b=5kIeInS8p+t4S6NXKwgDncsWqDUTkFJXU8EVl+SuJlHmUesOvipdDtpCWL9NP1g04JkY
	 avhj67z/ADj4IysSmQU7BXpQFcsJcIDpLnFosg0oPufP+ri/FwA/DLqNz8GmF3M5sapkG
	 Gb5ynyj8+PVrO7OO4wLFS/3byhjMqqkSdHpmryR3DIG6VsTdwmD0KYr1q2rDSgkIDBj/e
	 5dtVDYI02P92racjeEgGd8WiHr36/oA6gQPf1dfGr5VUe895sgnhyNb/svR6DfYXXMcTq
	 VubSSS6ut9ti3C2WYsyiHwQEYrWTS1X0bVhsuOd4Xo7hHmcZvUjgh3THBTjSFuVoHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rS74Kl8LOOubjxpkRULMihC9Skiz13LOjsddAm7g13w=;
	b=4PV2vrtsYM2ouqzgP76NtAQnPAZ8bulMZENlHB4BnJQkavKzs8H57q1xE29W7ZScNU/q
	 IY2STeePzQCXCZdYBp8hp4XvYIg24/d9Gs1Fhvtkx8Pu+OZbwLvL1zmmlxs2wou2fiePH
	 JT3QVNeXEl5yv242GhGdbPxdY7OtR4YAevPukZTRJEvT1YEe3M/lYd+Xg0O3azTE4WPMl
	 rPyBu3bexXnyNwp0R69EKMDZNavLNvObUy+pFPXsvwzaVYVW1dLXtfLWyKGQ1JrbDS9Bp
	 UVCXrYu9S0kRJiu6/WHjcQi+2X2ynWT1r6YA+0+2i+u48kaeYDoLMeo8ElZ4rB8oL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="XdBrm/PI";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E0B606A31D
	for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 19:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=XdBrm/PI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1897132eec.0
        for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 11:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797537001; x=1798141801; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rS74Kl8LOOubjxpkRULMihC9Skiz13LOjsddAm7g13w=;
        b=XdBrm/PIxcDZNYJ5SayR0kyp7GIO25xrz9eMYii71nyHbHtTyJmbIWnMl1ABS1hSlw
         Pv+ZfQkZZQUflhg9o3waFIkG2B8B9TxADpOFVFvom/qP2xtDAb9RWWLcQXamgauj3L5G
         ZkLOzVi4aWYhGJZHgUyl+oeoqvJRH0BhdcNNmWSFLDzFkW0TSIA4IKd5bEcarAT3o7TR
         q1wh+kRbuRq7COpu9eg5l0gCra4bJYVYqCzlf4LPAV7DU69U3UzXt8ImWKSe4TTmSjPy
         YpS1EMVx/rtSdF/AUWIjHngOIbiw4KnMZ/K4BfTKaG33+fSs1Q806C7Seu7PHjBkS+yt
         WSBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537001; x=1798141801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rS74Kl8LOOubjxpkRULMihC9Skiz13LOjsddAm7g13w=;
        b=BfnNiitnGvcRNQ+9+yooKuwQOjHpZ6uOOXs4lvXyiaV5obmQWUbQz99r884UJvIY/9
         wyOxPiWfvbGEa6ykBQfs+9liRgD6p4zuDaOja+q+Z6TCn0T5x/wIGHRYoXGDP8ypLZiq
         H1cK5sczJVbn1ZnFm9tP9qtPmPEoHUhNLbv+lwJy+EkYSnDKahFs+JMOoosS/h/PGHxG
         gxPLqEAijYmYYRy+ZDO3Y7pD/pV88z8dMc/Sz8YnYZVpjZ+PtalWhxt0dJXAISTCpNdW
         V3MuamFqHUPrdzizoDX0BFEUO6nZweINd7b0XKLj0o7+YI6uNbguLZO7ngWvVPVBzcCx
         IKpw==
X-Gm-Message-State: AB4q+uGN7RYraAovmeDZVUewJwDb8AOZQ/g7OOuvjMYcFyKC/jJogkzw
	8bL3fA/2a+LAtY94OhPgumcbyh3MQb3pmYFv1BpwKhMMsYHPzp5bT1PVEPQRTNnbGVpDcEroh7V
	uWgeQRCIGBvGGFriNEReTDLHGH/YOM98dSPPHleDXhDYcvFQQOLkLTDS7CquV9P/oL5EG9JB/oO
	uWP2fP/txsGe7vEPdfdQSrG/d6t8AiCTaeJQR1PqED2jRKSQE=
X-Gm-Gg: AZFdTZeyano8m28xAu9vtiFB2bMeo0sOVqii8oNzdNAKXEx9vuV1M24dVbMZWVbOL4i
	tORismF9uhJFT6MLF5DLwEeYvJBkPshVCqKQ3nlyuKyjVD1u/zlcVTHHMZsc+EsGoZehoBnsquC
	euKCMbVwiwQp2XkkUsrU3F9E1k16m/WQmL5XbK7rATI+Fiavw/isIa74uTSheS95ujNvT0hiX2j
	X7LBqNxAq0dAACl/mgBSFqGx+gKkVuvAVsQABQkM8X8LrNL1Lehzc/uEMCRlL9dEYdhkF9GIIU/
	X09wi0FS21Wb/qsmDiL1e94MrVA87PV1vO5TmbkluUaWNp4bGseid/EVhimGj026jz6ugSJy3+U
	PqsNTV8wh/yOC5j3oheeGFeTtTxQLTGy04PrbLHMyt/oEKnOMWwrzjMSGF75dRrBWTvi0QgWVVw
	fsSaSgrl10XIqX0FrSzvT1t6vAARK03EVT9AN7mVehIyqoLKbWUUh+ykwsK3n+FzF0SYZGhBFVH
	s98SDqRAAjd3nfpUKtXT5upmZjxobG9luJL8eFoYcBmgAN3A/JEH/Ck6HOnv+a9c0IZfJP7o7kT
	GVEXEJrI6URnz5BYJV7TPTquJvRGDVFwApktqOfSFIT9+FaznUlBVF0G+tZcTFN26NlEWSL5cVx
	2HXPflRX422R+0sPCRX30DfCe9kwmzw/VsjWpe29gW/BzoZJvvL7kEpCHGsHTGhEk0h+yfs/p3o
	S1bQcoQCkjUZvOGiWUQK3trbNtG0GZcUvnj/VUtMSx
X-Received: by 2002:a05:7300:1887:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38a7221d449mr3351554eec.2.1797537000552;
        Thu, 17 Dec 2026 11:50:00 -0800 (PST)
Received: from brian--MacBookPro18.purestorage.com ([170.85.201.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm16289834eec.19.2026.12.17.11.49.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 11:49:59 -0800 (PST)
From: Brian Bunker <brian@purestorage.com>
To: dm-devel@lists.linux.dev
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	Martin Wilck <mwilck@suse.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>
Subject: [PATCH v8 0/1] multipathd: recheck WWIDs of re-added paths with the device
Date: Thu, 17 Dec 2026 11:49:51 -0800
Message-ID: <20261217194952.61909-1-brian@purestorage.com>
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

Changes in v8, after Martin's review of v7:

- A path that is left out because its state is still pending now logs
  "path state is pending" instead of "wwid not confirmed by device", so
  the two cases can be told apart in the log. The behavior is the same.

- The cover letter and the patch are threaded again. The v6 and v7
  series were sent without In-Reply-To headers, which confused b4.

Changes in v7, after Martin's and Ben's review of v6:

- v6 left a PATH_PENDING path in the path vector with its udev WWID
  set and added it when it came up. Another uevent could have made
  adopt_paths() put it into a map before the WWID was checked. A
  pending path now takes the same branch as one whose WWID the device
  doesn't confirm: the path is left out, its WWID is cleared, it is
  marked INIT_MISSING_UDEV, and the checker retriggers udev after
  retrigger_delay. add_when_online is no longer used. Doing the SG_IO
  check on a pending path isn't an option, since the INQUIRY can block
  for 30 seconds with the vecs lock held.

- The over-long line in multipath.conf(5) is fixed, and the text now
  says that a path whose state isn't known yet is left out as well.

Left for follow-ups, as discussed in the v4 thread: resetting
pp->retriggers once a path has a confirmed WWID, rescanning the path
(possibly asynchronously) when its WWID changed, and a mode in which
multipathd never trusts udev for the WWID.

We've seen the problem once and haven't reproduced it. We have been
running a v1-style patch on our test initiators since then without a
recurrence, which at this rate doesn't prove much either way.

Brian Bunker (1):
  multipathd: recheck WWIDs of re-added paths with the device

 multipath/multipath.conf.5.in |  9 ++--
 multipathd/cli_handlers.c     |  2 +-
 multipathd/main.c             | 77 +++++++++++++++++++++++++++--------
 multipathd/main.h             | 13 +++++-
 4 files changed, 79 insertions(+), 22 deletions(-)

-- 
2.56.0

