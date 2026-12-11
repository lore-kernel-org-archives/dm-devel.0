Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025957;
	b=NiPlK/9mMNabASoZrMPkOLhnh4kd/Qzx/nxxHaf4YTrKwZNV3eHfxyGYuMvJKA4rwUN6
	 jnI/kWuhCYzFDfG1kQK/ARNgVdcNzwZC19j5UHpbo+FbE/EuW8uipxM/LMokSKmhk5gXE
	 yLusD/tOCy78UtajwApauyvLxraZeGXq/vi9TRtPpT1jyK9zOeUB0f/etV2mvtDhpGRJ5
	 h1UP9wBchiLqyKOJEFTAIFEBoOVFfPSQSrrO0FeifA5znTfAopUrwVVcPo3te9XFESkpe
	 jZiPMZdFSJfP5EaonWDUBL36EB9pVANHjSZDcIh/hgEbbEdK2LW19NzLmSKtPUNOojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n6XaB4CSX+Uc3H0OHugBubzyStXwEq2YIzqMNCzmGhg=;
	b=tTOupG/1cEHmiTc+1RDk5YX17f/h3bjjsc1ZdxDMXlBXUlenLefebUXjkq9RCYMskLII
	 dDI7VaRMMPY/DGsPwwVTh/x67a6JRWzddSMAw/46mhMFHoAX91NnsVD2y/ykJiyqI2jCd
	 n092GtmQtml+tPI+i9F+FglKAyJf3v44Y0WlHPJGSl4+6o2fYH1pSsZWvQRORdiNqCDvC
	 UGxCpSJ4nSuu5+y5lZ6KxV/D1zZqOR81iDDsDS9TrpvvZ9Umn6cFmgxI7yuOgF5k3Lt0O
	 6q0LG0vGGFkEZ7NMI4FXfuflBroXEqXjb3VHNbmaEFH9Fo6dLuh/SfTZxI0B5pn3JcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PzWPNpka;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED3E606A325
	for <dm-devel@lists.linux.dev>; Fri, 11 Dec 2026 21:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED3E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PzWPNpka
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so2390933eec.1
        for <dm-devel@lists.linux.dev>; Fri, 11 Dec 2026 13:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797025955; x=1797630755; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6XaB4CSX+Uc3H0OHugBubzyStXwEq2YIzqMNCzmGhg=;
        b=PzWPNpkazBydmZCWRPPzRVfKsPniCi+jlNJPd6O1c0iFYFZ4Lc+jI5Gkc1L1s23s0w
         mQYHXLhhJV/UUCN97KRyvylk3Uw2EhwpLsz83ctVh/PoUppRU/K1xlVTR9M6mhuI+rk7
         0FfY/bXv86UKf23m7AoyE30aHzXc5utKJiRioJ6dV9Vanlfjbtjug2w17uqmDAt6SynG
         IMeudyvj7o4+AM0Ox0guuFAE+TbNXs0TqMFMxwmMTBYQYOIqh/+DipTYGu1d7IDletor
         8MhkRMc+1LYjRG12zz9Ll4vARRL/zaSub45UyhMYXYaXeOlPn+kvBi9Vmc4ZOKANCLmj
         KqwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025955; x=1797630755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6XaB4CSX+Uc3H0OHugBubzyStXwEq2YIzqMNCzmGhg=;
        b=2ZY7Zi8avSV0STc533Lmbl2rB1Kers5T1MZl/M033F2mQi62xWGNGaq55eIZqM/b5R
         B5j/EDxfNa6G+4xUYRwPlhAeDE1498/qpO55r/zIgoImasnyA/hYAZq1nq1HFSblznO3
         joEgD1T2O/GUiQLu4qKxfprk2ggH8mlAtQiJcx5yqGAsGTIUzRNNDi18n2UEPQqV99Rb
         pdKKQy1TfQ1hEOBrnovnraiZVYqZUmhRZRcok5NEwztFBKR+ulhxor4kVrNYdi3JIP+h
         ijjfentifV8L1vmDgC9Vu8bN2rILtAv5DInf3Skr5dt2fKcwCOExaP86/1QXMxdSKzCC
         c/Ow==
X-Forwarded-Encrypted: i=1; AL+hErE2tCY4hNNuXOhEDDvgw930i3/ap1gb5Im+4tMw07A7e+u9Iowj56GFLZLu1oPp87eOdhQnaYUaHQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEK+thJNZfqaNuJr6r5jGzvnlFjgmnHpG/iXZMUoVGquvKUuN/Z
	7BMwzrxlcmU/Vn2ulVOHzEqX47wihzb+R0kCbigyjcpH+HqAPmIfotsLclR1KSKVmU1KQVgLfJb
	z/wB3HcA=
X-Gm-Gg: AZFdTZcuPJ0S/71MRlD9yOMxEkZdOhdmGgCw0/glF7AyEBUkOAhvd2bAawG769PjwXL
	+OS7IA5j3K7BNRXLDkv7Cljf+K/qz9t9WuFedC0D3h5XRWtQwuX4rMI8DR8xZkd02MeAxSYQCY3
	Fw7eB3iYRJU3PJfKQtz5q+hRuVyNWwJu3ItQ0LGmt6SYfvQHBUIrwcoZk6QVDQAuy49dC86ZKQ9
	UQD483GuBg9nx8pFyNmf23QqpYGrX5iurmrdC8Tqem406/a/1J9oyYkVC4rOI7IKjGYQLpvHVaM
	9BwOEVlLn2TLv63LtA0Qp6MRh1toS8jWxiUz8qcWPli3YrHZhKoGTl06PSzbdOm/xTgMQFqnjIU
	sj1lp3TqG75hyZsvF9DPb0ztldQ3jCJIdMjCUOhox3LKngKnN4HU1VN/z/Dg0xNPxK+iMzTAQoa
	C1I2hmpAO7ISe7Kl6skm5WNdsHoJwLB38+I5J77GtmAZnG16veM+tHzac8EPstG81HBX0qMI1dI
	TcLIstTQ260xUzTGpYGogJg6ci8kX/9+ezmkkTYYuvusRc5FGPnssLMXlqjTb5qh0oHKENtwDrF
	dlRld3BXkHXs1YWw/c3etE94m+uA1ztsJoiLgBcNAr7+9c9+3wmGoAXwh4byimw9Iu99yzhSljN
	KoaROmkK8/LRepGO8eP4H08ugk8mQYuCaKq5GiIpjkhbNkT2git6APRJIPxvL/ILaGJefnyh0F1
	O8WCQZ/YoJL7uROUn9bzFupBle
X-Received: by 2002:a05:7301:3f18:b0:385:774:fb23 with SMTP id 5a478bee46e88-389f63128b3mr25133eec.6.1797025955131;
        Fri, 11 Dec 2026 13:52:35 -0800 (PST)
Received: from brian--MacBookPro18.purestorage.com ([170.85.201.60])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f3924001sm1449257eec.12.2026.12.11.13.52.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 13:52:34 -0800 (PST)
From: Brian Bunker <brian@purestorage.com>
To: Benjamin Marzinski <bmarzins@redhat.com>,
	Martin Wilck <mwilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	dm-devel@lists.linux.dev
Subject: Re: [PATCH v6 1/1] multipathd: recheck WWIDs of re-added paths with the device
Date: Fri, 11 Dec 2026 13:52:14 -0800
Message-ID: <20261211215214.36725-1-brian@purestorage.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axxrVD7gocZvM-bg@redhat.com>
References: <20261209223621.78026-2-brian@purestorage.com> <179701111891.19739.17527202704524177621.b4-review@b4> <axxrVD7gocZvM-bg@redhat.com>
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

On Fri, 2026-12-11, Benjamin Marzinski wrote:
> On Fri, Dec 11, 2026 at 06:45:18PM +0100, Martin Wilck wrote:
> > Thanks for taking care of my remark. I may have led you into the wrong
> > direction, though; sorry about that. This alone is not sufficient and
> > possibly even dangerous. If adopt_paths() is called in any other code
> > path, for example if an uevent for another path with the same WWID
> > arrives, the path will be happily added to a map using the WWID that we
> > don't trust, which is exactly what we wanted to avoid.

You're right, I missed that. The path stays in pathvec with its udev WWID
set, so anything that calls adopt_paths() can put it in a map. v6 doesn't
fix the pending case, it just moves it.

> > 1. treat this path as uninitialized: clear pp->wwid and set
> > pp->initialized = INIT_MISSING_UDEV, pp->tick = retrigger_delay.

This is my preference for a PATH_PENDING path. It is the same thing we
already do when the device doesn't confirm the WWID, so a pending path
would go through that branch and the add_when_online change goes away. The
cost is one retrigger_delay and a retrigger, and it uses up one of the
path's retrigger_tries, which is one more reason for the pp->retriggers
reset we talked about earlier.

> > 2. attempt the WWID double-check even in PATH_PENDING state

I don't think we can do this safely. The check is a blocking SG_IO
INQUIRY (do_inq() in discovery.c) with a 30 second timeout (DEF_TIMEOUT),
and ev_add_path() runs from uev_update_path() with vecs->lock held. A
pending path is one the checker hasn't heard from, and that is the likely
state during a failover. So the INQUIRY could hold vecs->lock for up to
30 seconds, longer if SCSI error handling gets involved, and block the
checker and every other uevent meanwhile. It could work with a much
shorter timeout, but do_inq() has no way to set one, and I'd rather not
add that for a corner case.

> 4. Can't we just do nothing for PATH_PENDING paths, like in the v5
> version. recheck_wwid means that the path will get rechecked when it
> comes up, just like paths that are down

That would put the path into a map right away using a WWID we already
have reason to doubt, which is what Martin objected to in v5. I'd rather
not add the path at all, and option 1 costs only a retrigger_delay.

> 5. [...] if we just did the same thing when we found a changed WWID in
> uev_update_path() as we do when we find it everywhere else in the code,
> basically handle_path_wwid_change() but using the new uev->udev. We
> remove the path and trigger a rescan and a new uevent, and we don't go
> into uev_add_path() at all.

I like this too, and it would also handle the remapped-LUN case you
described, where the size in sysfs was stale, which the SG_IO check
doesn't. It also makes the check in
ev_add_path() unnecessary. But it changes how a changed WWID is handled
for everyone, not only with recheck_wwid, and I haven't tested it against
the failover sequence this patch came from. Could we take the small fix
now, option 1 for pending paths, and look at 5 as a separate series?
Or, if you'd both rather go straight to 5, I can work on that instead.

I'll also fix the over-long line in the man page in the next version.

Brian
