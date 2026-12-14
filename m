Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281561;
	b=HzFBDtUV7N5AfInlQ9DiMgknmcE3njo2IMaUqAveUd68gPllst3UYzCqZSwQ5sPPuGJ3
	 vbIxkBXD/c+q4VBWLBFRgcxZQxDCXHScgqSbfbQxP1rZJx1HHF3N7uLz/+3Pnji+oeySa
	 JQGElt1rPsX0Xvo/F+hdpzjAmLLnsdZP4kXqflVjkecuzsRLpL7HW9cmtdQFTO94yogFT
	 TiqLBGcB3cQaps9Ffn/TBg4cNlUKUQ4049ehYXWU1W33FFL+koRNA0C3z7//DpmumR0qi
	 iM1SE2fJLrRD8dm4WSN/57uq1AwQBNd+0qZ04JHSg2KSGzLAQC+EMFHqCsEhNf5GLGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281561;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=svZrpoBL4GXjurQwk/g9DOZF2gu+B62jYyuNOZeIzqo=;
	b=rUaC9SZA+XvCKCgZylFlZxHaGjOGti8QI9wLSg9AnXmWPK/1lzpOTUsjeSZhgOXToxAA
	 fGJu731ZlUdcFAqHPyAyZwQ7kekwa1nhRitSB/rEnbHnXRtBvXh9sWvv1lt+KoLS8p8a9
	 KPRRXAPxgFoD4uOVAVukPs8+lQ74mGrnJy/fNX9IycETKVZGrC12zsNWjJnpgIaQ24X1I
	 uHBZNJKn3CgHsUoVwdk9I5slf5k6lOq+MfqxPrekwCpPDcwrEXANLa3C15R1BL+gjwcEX
	 GhyhXZKDbEUzmJ5Yv7PWSd57dtf3hOadS3WCzzcfDBABXy/wKp6erHH+pYKIzk5LqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XcK7ak0b;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56D6606A338
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 20:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56D6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XcK7ak0b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797281559;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=svZrpoBL4GXjurQwk/g9DOZF2gu+B62jYyuNOZeIzqo=;
	b=XcK7ak0bG7DIL7rOK1Ji6/7xdJyyyhR8gguPUYKTdc1e1g7DMdbT/XSknzZAGQn/1M3x8R
	TrjJgZUK9LfsgcVByZKstC+uGQVcVLbrSGblp57R+6kFo/NcjMWWfMHT50TwUPHrKzJx/d
	dHEIbIVSAHujk3fLe5vGEDKdjnuCPwY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-331--a1Wz1hgOPiLuC8crLP3sA-1; Mon,
 14 Dec 2026 20:52:35 +0000
X-MC-Unique: -a1Wz1hgOPiLuC8crLP3sA-1
X-Mimecast-MFC-AGG-ID: -a1Wz1hgOPiLuC8crLP3sA_1797281554
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8DB3719560B9;
	Mon, 14 Dec 2026 20:52:33 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2BE101800286;
	Mon, 14 Dec 2026 20:52:33 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BEKqVlT2513457
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 15:52:32 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BEKqUTC2513442;
	Mon, 14 Dec 2026 15:52:30 -0500
Date: Mon, 14 Dec 2026 15:52:30 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Ganesh Andhale <gandhale@redhat.com>
Cc: christophe.varoqui@opensvc.com, dm-devel@lists.linux.dev, mwilck@suse.com
Subject: Re: [PATCH 1/1] multipathd: add a flushing reload command
Message-ID: <ayBXDj4CHwQovgnS@redhat.com>
References: <20261214172326.75443-1-gandhale@redhat.com>
 <20261214172326.75443-2-gandhale@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261214172326.75443-2-gandhale@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: yqMxymm94iPQNx891Lty9L_pRyaM9E0BUHz4sWYj41g_1797281554
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 10:53:26PM +0530, Ganesh Andhale wrote:
> Multipath maps keep their existing queue limits on a noflush reload,
> even if a user changes a queue limit on an underlying path device.
> A resize uses a flushing reload, but there is no command to request
> one when the map size stays the same. Users must remove and recreate
> the map to pick up the new limits in that case.
> 
> Add "reload map <map> flushio" to let users refresh queue limits on
> an existing map. Reuse the flushing reload path used by resize and
> preserve the behavior of plain reload. Document the risk of failing
> queued I/O and add a CLI parser test.

This patch doesn't apply cleanly. 

> 
> Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
> ---
>  libmultipath/configure.c   |  1 +
>  libmultipath/configure.h   |  2 ++
>  libmultipath/print.c       |  2 ++
>  multipathd/callbacks.c     |  2 ++
>  multipathd/cli.c           |  1 +
>  multipathd/cli.h           |  2 ++
>  multipathd/cli_handlers.c  | 28 ++++++++++++++++++++--------
>  multipathd/fpin_handlers.c |  4 ++--
>  multipathd/main.c          | 18 ++++++++++--------
>  multipathd/main.h          |  3 ++-
>  multipathd/multipathd.8.in | 13 ++++++++++++-
>  tests/cli.c                |  3 +++
>  12 files changed, 59 insertions(+), 20 deletions(-)
> 

[...]

> diff --git a/multipathd/main.c b/multipathd/main.c
> index 9bce4d6b..661a7615 100644
> --- a/multipathd/main.c
> +++ b/multipathd/main.c
> @@ -1734,7 +1734,7 @@ uev_update_path (struct uevent *uev, struct vectors * vecs)
>  			else {
>  				if (ro == 1)
>  					pp->mpp->force_readonly = 1;
> -				retval = reload_and_sync_map(mpp, vecs);
> +				retval = reload_and_sync_map(mpp, vecs, false);
>  				if (retval == 2)
>  					condlog(2, "%s: map removed during reload", pp->dev);
>  				else {

This is the hunk that's causing a problem. This patch appears to be
based on top a commit from sometime before eca7dde1 ("multipathd: don't
leave maps read-only after write protect is cleared"). You should rebase
this patch on top of the "queue" branch from:
https://github.com/openSUSE/multipath-tools.git

-Ben

