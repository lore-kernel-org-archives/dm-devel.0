Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032569;
	b=AYSI9siZA59Kf+KyPcdyzC9omzJU9qGVqDzgKUYVmA/D8UOjkMGdC5ipAV95OiVmx5/o
	 RTY4/d7/k0CKiuG0r6WbAMYTcJ/D4cMsWJxwLs6V5ROYbLmJJ+XB7oYO3YW09VOQz9g5K
	 NEwcuoI+i0p8wGcp0M9Ar22Wq1iaF99brX06//MrDORtRaqdT4lXwnmgVwDe08w0wvfKE
	 puaPTTgQxEHdcXYMMRciANwoP6PCY2LRjRX3Jv5NfnQvkA3M+6rWXFutypNOzleYVo8z3
	 A9slGL9TD+v5EOzUaB4NZHI/Rr614Y0nGW9yooTU8mP8+0Icu4YJqHd0Ch/GBRl90gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032569;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=eCFXNFbIImfUFGqVLsRqoXUYFHexrQjZp1KppjtknWM=;
	b=w71t+ZL83Z2lzwyRQFTXdKcnkKlyoybjoT74HQdo34Dxh+Pa44k1/IKJGzUPp3BTed1A
	 19jk+UQ5sDoZ6AzMUeh3hwwxb5Ta+9JHjFx1m9/Fs2c2g/zvk0iDHgK9p3GR13wrcB8V0
	 Q8YQSpXDx/4pkXMlOTs1UI8URrE5PPSJoDLsXy16yFeKbe+Rk9ipw6fm+wRaPUb2lYhsL
	 YR53Gar6H/oJEaiDk4PLoHKvHtCiJ6mhyepe1Qc37+Rd4Qc5dW9gzfSlpJtqEJNUof4+k
	 ZGN4txSS5wnHKHD7pCoMt42UNcFkET+NGqC8/qPUK/atuGx9ZW+I7ine0miZOXPaAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H9R10jp7;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F33606A325
	for <dm-devel@lists.linux.dev>; Fri, 11 Dec 2026 23:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F33606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H9R10jp7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797032567;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eCFXNFbIImfUFGqVLsRqoXUYFHexrQjZp1KppjtknWM=;
	b=H9R10jp7tjxoAz1Efj4UVGVdUa+3f1Cf4aU9ag49wyDXAFRf33zcA7sEHPqOpTjONyZ1m6
	p6Dl87s8GUfqQDSSyRIiixUryLtJa1N5nJiTBJw8UF4YQ/vaj/xyvAl/viya06pUEuufy/
	+VqpSP8rfc7R7frsuGyYXO/NpkfjjKs=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-124-a6HwvLSJNdC-z-72udwNTg-1; Fri,
 11 Dec 2026 23:42:45 +0000
X-MC-Unique: a6HwvLSJNdC-z-72udwNTg-1
X-Mimecast-MFC-AGG-ID: a6HwvLSJNdC-z-72udwNTg_1797032564
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4AE671956094;
	Fri, 11 Dec 2026 23:42:44 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DBE83180047A;
	Fri, 11 Dec 2026 23:42:43 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BBNggKP3197836
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:42:42 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BBNgfnC3197821;
	Fri, 11 Dec 2026 18:42:41 -0500
Date: Fri, 11 Dec 2026 18:42:41 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Brian Bunker <brian@purestorage.com>
Cc: Martin Wilck <mwilck@suse.com>,
        Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev
Subject: Re: [PATCH v6 1/1] multipathd: recheck WWIDs of re-added paths with
 the device
Message-ID: <axyKceHnz8P3wTK2@redhat.com>
References: <20261209223621.78026-2-brian@purestorage.com>
 <179701111891.19739.17527202704524177621.b4-review@b4>
 <axxrVD7gocZvM-bg@redhat.com>
 <20261211215214.36725-1-brian@purestorage.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261211215214.36725-1-brian@purestorage.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: A3dnBVoeYmhGaZkn7qaUXFB1j0FTHdwtb83_ZFk-BEg_1797032564
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 01:52:14PM -0800, Brian Bunker wrote:
> On Fri, 2026-12-11, Benjamin Marzinski wrote:
> > On Fri, Dec 11, 2026 at 06:45:18PM +0100, Martin Wilck wrote:

[...]

> > 4. Can't we just do nothing for PATH_PENDING paths, like in the v5
> > version. recheck_wwid means that the path will get rechecked when it
> > comes up, just like paths that are down
> 
> That would put the path into a map right away using a WWID we already
> have reason to doubt, which is what Martin objected to in v5. I'd rather
> not add the path at all, and option 1 costs only a retrigger_delay.

My reasoning was that this is no different than what we do for PATH_DOWN
paths, except obviously it is different. We treat PATH_PENDING paths as
usable in the kernel, so we could still get corruption. That was what I
was overlooking. Makes sense.

> > 5. [...] if we just did the same thing when we found a changed WWID in
> > uev_update_path() as we do when we find it everywhere else in the code,
> > basically handle_path_wwid_change() but using the new uev->udev. We
> > remove the path and trigger a rescan and a new uevent, and we don't go
> > into uev_add_path() at all.
> 
> I like this too, and it would also handle the remapped-LUN case you
> described, where the size in sysfs was stale, which the SG_IO check
> doesn't. It also makes the check in
> ev_add_path() unnecessary. But it changes how a changed WWID is handled
> for everyone, not only with recheck_wwid, and I haven't tested it against
> the failover sequence this patch came from. Could we take the small fix
> now, option 1 for pending paths, and look at 5 as a separate series?
> Or, if you'd both rather go straight to 5, I can work on that instead.

I'm fine with changing how uev_update_path() works for everyone. The
customer with the issue didn't have recheck_wwid set. That's mostly to
make fetching the WWID ourselves opt-in. But I'm also in favor of
getting something that we can all agree on accepted, even if we re-work
it later. So if you and Martin are happy with doing option 1 now, and
then looking at switching to option 5 as follow-up work, that's fine by
me.

-Ben
 
> I'll also fix the over-long line in the man page in the next version.
> 
> Brian

