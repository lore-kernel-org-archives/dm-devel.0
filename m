Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426018;
	b=MxEFAj8e2l6/mencuPjAWLTGv88tMCZ+uqbRYhYIm/omFx4/FWn9dWM//El7WTFKcUbH
	 H8gLRd5K/xb6ikZ7rlnsYunb6PEudsGYD71rJV8DfRCkqZ/feeeO8OFUlGLbAJR0sM+1z
	 VPIvcWcFDg9KEYEjqUACYDJua2OnhXPhfGYo27w8KXvxgvaSmvwhOIbJeG+k0jUvVtxpJ
	 aKW4Xdml8hnYMMWpDioszzVp1MoZVhTc8bXXbvhiX3pBlm1dGZ3Ot2JtpDV8vHmWaqbDC
	 vF5m6KCp/ZongsGfk/zLwSWlIyxRnhzMRvoUBRy8A03LVcHVgIckJL2R4t68YvUs5+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426018;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=GnFjdNnvUXPhejWj50zMZTvOyNdBY/hshsfeoa+CAoo=;
	b=XW7t9pugaHNFqzRZsdcsY/CVcxfIkiQyk/vct0SJdglXE9cojCoOSWNpgHL0BbD43aTp
	 0t+I+cmI8l26CGqd9AwOH5US2ZJwuy+EeBVpO78zXHTQIqaKw5SeEEcJ4S2wMMgC02aG+
	 P9Zda8Y2KbpUQNaYAEYLMlDcxI4Y+LaR3qp6paz/mhPzLyfmHk45jOD1O7gvaru8D812z
	 AMvxx/kMfHmre7Z4sZKSkpuFIbv3rp+iTPjz8MnUxw15oNPLV+qMkUDG9DecuGW8D3W8R
	 /9iABB7mapNuHhtiGdWmWR1rqlZQ4FSE2UxeXpKwMTtoV2p/pLSleP5Z/Cix6KLRN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BM03CbD2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BDE606A32F
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 13:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BDE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BM03CbD2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797426016;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GnFjdNnvUXPhejWj50zMZTvOyNdBY/hshsfeoa+CAoo=;
	b=BM03CbD2VaqzewPMhGPs44YZgx4g+udRdRqRjl9kUBHhKge8KSs5CqOE7eH+DxzpNKWMCm
	9anmlmbtsvom3LHA+Moe0AYwHQIznonTYnzok2WGS2eVWZdmRGJiyzpJw1A1H9uhiUi+HE
	bdqja0UXA8W57c2zsE/612nBM1GH6Qo=
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com
 [209.85.167.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-52-63e4tPRcMiOeMsJoP7uH_Q-1; Wed, 16 Dec 2026 13:00:14 +0000
X-MC-Unique: 63e4tPRcMiOeMsJoP7uH_Q-1
X-Mimecast-MFC-AGG-ID: 63e4tPRcMiOeMsJoP7uH_Q_1797426014
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57fc242db57so1131546b6e.2
        for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 05:00:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426014; x=1798030814;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GnFjdNnvUXPhejWj50zMZTvOyNdBY/hshsfeoa+CAoo=;
        b=bjyvekCZadKUdrZkRlgC1/4SC4DeYdis9/vkxuMXUN92y/SsPKs9D7uPg2svEihG8d
         ycpmZ/TXLUpMkd6kMR3ls2WfvAAFQBwIuFYyjPWcGINX7iGGxzmlDr3pGqGsZICSwQU4
         D4D4a2ofg/99hA2ywxU+mfeTz0lGwwJVPVTTFcEDWtnU3Q8ZhLPF7Zo49oibA8iwv/pR
         eXWcUCudF+5tE1d9e2CfPFGzK3VCMTJho7Z4yOJ82PsyGCX9HrT7qU7e3HW6WiVNbJFv
         9i7SELuv4tQxiq9+Cqk6rJlfE3p9N+4+3wVfDkBfS14Zg3wznpeiZ8/3ijuQHGMjXw/b
         SsbQ==
X-Forwarded-Encrypted: i=1; AL+hErFOp7ClSx8V6CuCwOdbMg5hSPxjwRfZLWTzQBW72lm+TOCe/Bq4N/MoUS8XlZDQ0MtLuTtF8MG76A==@lists.linux.dev
X-Gm-Message-State: AB4q+uExFBgLHGMpJVKigDoZp0LeISudgEnti5BfUYwrxoQ1jeDtM0nR
	Ubmlb1WJiAk+6y2SvH+9UbFi9l8pNGwRDM2/6VTYZDvfVBdsG2UnwbVqJfLEUVKgthtiAn5yOZs
	XBqbnE8bxCZgh723vF7FJ1QgFOxI7pIf0/5l5/aBSrKIUoa8/Kk1xsqDNoTJAHXh4gEge82JgMO
	ZMxPOYE+sgqXw58ChRftMj6teH5x+XAubufVA=
X-Gm-Gg: AZFdTZdb2OWKdz3JyXCmIbrLbhS6yVUoI+SlHQrP7nslOh9pC2rGYO9y46Y/q/5O4St
	Kaj57wyoniFuy8uErQsWqwP7bdbXIMOJ0XclpnKTliLltoV5eRVsW6fRNncyKNsg2YW8Nu2gAnv
	XylF6acAzz9xm8yOEmQJFBH3EqoBFelLNSaMm0hg7IayhXQEEQvrWYd+gwAkiba9PQEPUL
X-Received: by 2002:a05:6808:1a1a:b0:53d:c86f:d331 with SMTP id 5614622812f47-581d95ab90fmr2737731b6e.5.1797426013572;
        Wed, 16 Dec 2026 05:00:13 -0800 (PST)
X-Received: by 2002:a05:6808:1a1a:b0:53d:c86f:d331 with SMTP id
 5614622812f47-581d95ab90fmr2737710b6e.5.1797426013057; Wed, 16 Dec 2026
 05:00:13 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214172326.75443-1-gandhale@redhat.com> <20261214172326.75443-2-gandhale@redhat.com>
 <ayBXDj4CHwQovgnS@redhat.com> <CADDVwmCnrB=a5gtF6Kh3_5Hj7JmrpXvqgtOs0ssXLoPy556MMw@mail.gmail.com>
 <CADDVwmAv4NWb90-_wPQutHWhL7VwL9dy_oQ18XTwZbTmKrp8EQ@mail.gmail.com> <74f699076a073b78c21d36b9d339f6ec33616de3.camel@suse.com>
In-Reply-To: <74f699076a073b78c21d36b9d339f6ec33616de3.camel@suse.com>
From: Ganesh Andhale <gandhale@redhat.com>
Date: Wed, 16 Dec 2026 18:30:01 +0530
X-Gm-Features: Aa3M54qJm6uWUpQBxkLo7ZVz5jfTtgxjQzCPT34NmQx1l9dXk4IdubNO5Ev6SLQ
Message-ID: <CADDVwmAtFJ5U6tXKgEUEkxc=WjMJCBe74MuFEYgaeDumeWe7Ow@mail.gmail.com>
Subject: Re: [PATCH 1/1] multipathd: add a flushing reload command
To: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>, dm-devel@lists.linux.dev, 
	christophe.varoqui@opensvc.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: II-NVDdRV3yWBYIeH2yhTbHUymz2gUSPj8Wr_FVZLcY_1797426014
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Martin,

Thank you for the clarification and feedback.

Understood. I will keep the cover letter subject consistent across
patch revisions, changing only the version number (v1, v2, v3) unless
the scope changes.

I will also mention the base branch explicitly in the cover letter
whenever I use something other than the queue branch.

Thanks for pointing this out. I'll follow these conventions for future
upstream submissions.

Best regards,
Ganesh


On Tue, Dec 15, 2026 at 5:11=E2=80=AFPM Martin Wilck <mwilck@suse.com> wrot=
e:
>
> On Tue, 2026-12-15 at 14:15 +0530, Ganesh Andhale wrote:
> > Hi Ben,
> >
> > Dm-devel rejected my resend because my mail client sent it with an
> > HTML part. I will resend the patch as plain text.
>
> I can see the v2, strangely with an earlier time stamp than your reply
> here.
>
> When you send a v2 next time, please use exactly the same subject line
> for the cover letter (except for the "v2", of course), unless the
> subject would be completely wrong (in which case it wouldn't be a v2,
> anyway). You used "allow flushing reloads" for v1 and "support flushing
> reloads" for v2. This confuses the "b4" tool, and myself, too.
>
> In general, while basing series on the "queue" branch as pointed out by
> Ben is preferred, series based on "tip" or "master" (aka
> https://github.com/opensvc/multipath-tools) is also ok. But if you
> don't use "queue" as base, please indicate that in the cover letter.
>
> Martin
>
> --
> Dr. Martin Wilck <mwilck@suse.com>
> SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnber=
g,
> Germany
> Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
> 36809,AG N=C3=BCrnberg)
>
