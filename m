Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654844;
	b=d+RSuF/Skp4EiJf5J3FLZz9K2zBM+5c1QQ5GO8eO1tPeO9QPmtk8y+NAMoY38n4A9w2G
	 ncLo3YzsBCZrp+gHYJb6zjqIhJa8ESlxn7WT149rIhgGdXbYBZ/4Au3bYJKVP6hOdMRBo
	 B6R0I4fZnnhmqHa2vHwGl2755/9S1cvoNSXPRx4AHwGNro4AIM0rfKMLowZdWYThboI1C
	 Y8URpChdBXRDxQKxLQsQuxeyyzx9Jgzv7RcY4lo0PjAM4z54/3zyqpx3usdsEtcktdfPY
	 EmdY0Pg20QAbkNyvk95wS1J8N2TAnzngTyAWfbY3qBIm14rRLf4iqmDuw6k43skPmOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=VVc41c/2ggsUqHveFpEqzUFHIqIV32M4a+N1ibdGoZA=;
	b=s8jbpsfQ5T79Wro9y5BQ+YwryNl4FShuHfAoZ71xlwxHltz3GLyc4GM6nHcmYXlHtPOH
	 Iusxg5npozRYxy+4NeJHO18TRiWQDEupHSYJO13XBHc/bxQ9yENVdCqdomUao9w9oCP6l
	 INgeIcEDxlGrvgAHDeeqwA/ivbyrOM3k6odjh7tPu3y/QCPjZdJeCFLxwFjyCp969t5iy
	 Z6qI3yRNK8lFP4lVsuAEQ3F0ulU6HGPL8MJA/B3zOdc5zD3IFtiKZXHjjec5NYpAgJtfI
	 NlVedS1jeU9UQ60ojugnWbxc0d0mVTC4DQIAVHo1fdWGaN+iChFBWLc1ZifgIMlbItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pfj2qSIL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1CD606A330
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1CD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pfj2qSIL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso29098765e9.1
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654843; x=1797259643; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VVc41c/2ggsUqHveFpEqzUFHIqIV32M4a+N1ibdGoZA=;
        b=Pfj2qSILEBY6s1VYdC0nP6jp2Fwz7s4uIhxggCDtXZPabHgSWo1clf+SYF6w7bd5cz
         BbDBSa8x3RgT109ijEpUy0YGmW3/PCNGGDu15OcmoTWl3OrVnjXlNAnTUA17mhNoycNz
         co7ip6MHCrWFlHSlzIsZm9KRxpr8gxMl+6VDdOaZDt+1LYiyAFZB7Dx53kPMcsxDb0EP
         aWuhypxsJNymd3HZDQLf/Jv4+VlXtSljjPPkBbAROS+joWNVR+aTGJ1On+eed9wE06Ho
         Mb2nNPu2XJzBv1YVESb7MwHus4TaP5kQe9eq5xkTrRsaElv07hhJ3Y39CWh6pBLEneVV
         TKiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654843; x=1797259643;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVc41c/2ggsUqHveFpEqzUFHIqIV32M4a+N1ibdGoZA=;
        b=MxhR6x7lreq65dkVhHQbicI062J85zUoiAq9yms6hFa3ZMQRyIWP4MqQ+m96egUUny
         KYjbzyEmVMBy/2FfzOKj1tlhXPbHtX6VFahdHUXRnhhWO+VVz/zEqTjLRexjzBQx8A7K
         DH/qw8zKyfWdiDEt6tCtIV8LsrFCOy7OPEBNdd9Jde8PMYspZgr1Bya+iuGVTZLvN2gz
         4BVHmYRrxNrM4j5IY0QULlqPJAkOqlUrT+vmzKP5XA8dtBXSCGUKG9nAHZ/7rZXDcMlO
         bBxq4S2BhFEovvdX5JtNf4h2OVkbUEBZc7aWm3iDeBDCJAMHtB6QttWPOcRafUirikNB
         mEqg==
X-Forwarded-Encrypted: i=1; AL+hErG1JuEYRKCt2ymv68H/cKWabc+cs/lETgxGqyBKYPZm5NIgd3FT/oJ9CSy2qNkWNS9PteSF63mrQw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8yKOoVqLKYGpnZeBVBTufSVu3Mga6+vQucjNpjvVAbjcKCBFj8
	/TsN3eWKozcxHCqA5aQyKfqCREG26REZoxVy+Fi5QIQHNO0n2vll1c/sUE+GpiluNdYRbb9b3cp
	dFLvYecs=
X-Gm-Gg: AZFdTZe6t8iyDQoltmvMvVj37/I4K08+rryIi3a7HT5Igh+Xv1+wKEXaUfV4wXxYXuR
	zDCr1eDyjNLDZZ00tS6Fgn5Im5F83yizrEOPBZmDQfC0k1QY3IHeJf5zwvlEX00ATnrvE5IpCD9
	KUkc3X70hrjKZ+Lb2JHKKq5lXqu2bele3HWfLMz0U9MSSCmXzeCbAei6DqQphF/jXZN0Y3/bq7U
	L6w3Gh+6wxrcLvyrOFacl0HSfRxtuwfhfda445LeVpfjls7poW9cmP+FPPUqrr+bqQC0PYi7+xH
	7cXwHi8grR4ILysaA2M5+0nLbhg2XfNU93LvkKhrUc71NGxqt1rqQ0mbgTI5hADztcrTknXzm2p
	N8rGeKW8TtaWSroVRPfWGgVaVX7uH3RT2N7B227YpRPQs+v4UL1iUaZU2DEwJDVpGNwYS+yW+9Q
	PwJYH+Zv7S8dHL4ANxqr14V/Mq7Hg1fr8v2bDziTwla91tV8ZLaxuFs6kqiV+ESWn2tnxZzhIBH
	iExdCUcJHdqHdYabQlWBG/CE/s6aohnVex5V/OXzFnGw/JTlMYyhy/tl7G6U6y3Cicm1BzYojjm
	QfSnc7rF8hN7xkMNtGMQLRAtHrMh8tRysQyaVXf/BblhwI9itIdRwbshjRiq0J4o987+hqgOMFt
	+Mq1k5vojwYkPXapLZ2aTa1Qhig72oUispLXIOvH37AghvnG7B9tObLUFss58SAIQJY6wh0XglT
	Jk
X-Received: by 2002:a05:600c:4ec9:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc04e66f7fmr17635335e9.3.1796654842834;
        Mon, 07 Dec 2026 06:47:22 -0800 (PST)
Received: from p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc422sm1198381f8f.37.2026.12.07.06.47.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:47:22 -0800 (PST)
Message-ID: <3135bfe23134699efe4d0bac6c3519d5ee10f40f.camel@suse.com>
Subject: Re: [PATCH 2/4] multipathd: add infrastructure for uxlsnr waiting
 on events
From: Martin Wilck <martin.wilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, device-mapper
 development <dm-devel@lists.linux.dev>
Date: Mon, 07 Dec 2026 15:47:22 +0100
In-Reply-To: <aw9cSjQfwyFJ3tVQ@redhat.com>
References: <20261126052434.725762-1-bmarzins@redhat.com>
	 <20261126052434.725762-3-bmarzins@redhat.com>
	 <179569332052.310906.11503714620320054070.b4-review@b4>
	 <aw2qaMZPG0gSeI8t@redhat.com> <aw9cSjQfwyFJ3tVQ@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 18:46 -0500, Benjamin Marzinski wrote:
> On Mon, Nov 30, 2026 at 11:55:04AM -0500, Benjamin Marzinski wrote:
> > On Thu, Nov 26, 2026 at 12:42:00PM +0100, Martin Wilck wrote:
> > > > +/* must only be called by uxlsnr_thr */
> > > > +static void stop_waiting_for_event(struct client *c)
> > > > +{
> > > > +=09/*
> > > > +=09 * As long as clients will only be added to wait lists
> > > > by uxlsnr_thr
> > > > +=09 * and only removed with list_del_init(), it is safe
> > > > to check if
> > > > +=09 * wait_node is empty without holding
> > > > client_wait_lock. uxlsnr_thr
> > > > +=09 * can't miss a client being added to the list, since
> > > > a process is
> > > > +=09 * guaranteed to see all memory changes it did. It can
> > > > miss a client
> > > > +=09 * being removed from the list or see a torn write
> > > > from a concurrent
> > > > +=09 * removal, but this will just cause it to
> > > > unnecessarily grab the lock
> > > > +=09 * and redo the removal.
> > > > +=09 */
> > > > +=09if (!list_empty(&c->wait_node)) {
> > >=20
> > > Tbh, I don't like this super-smart optimization. I would prefer
> > > just taking
> > > the lock. If we find this to hurt performance, we could=C2=A0 change
> > > the
> > > implementation to RCU.
> >=20
> > It just seems wrong to grab the lock every time any client exits.
> > Would
> > you be o.k. with having a special return value from the client
> > handler
> > functions to signal that the client needs to wait and a flag that
> > clients can set when they get this return? Clients who haven't set
> > the
> > flag can skip the lock, just like with the current list empty code.
> > Only
> > the uxlsnr thread would set and check the flag, so there's no
> > locking
> > needed.
>=20
> O.k. so that specific idea won't work. If the uxlsnr thread gets
> cancelled between when the wait_node got added to the list and when
> the
> cli_handler returned, the flag wouldn't be set and thus dead_client()
> wouldn't remove the client from the wait list. That opens a small
> window
> where another thread could be accessing the freed memory while
> calling
> wakeup_event_waiter(). Instead, I could just set the flag directly
> when
> the client's wait_node is added to the list in wait_for_event(). The
> rest of the argument is the same.=20

Ok. Looking forward to your v2.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
