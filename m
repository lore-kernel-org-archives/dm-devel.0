Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751192;
	b=HrVoPg1CO4l24O60A6gTnk2xAuPEtdzbFwBwOwpcOmcG74EZj7kQNSazdab8hldRXuki
	 TVAchKEuEkAhDHfKJ8Tm64wbYIoyrE6sPg02Zmj0OwGBxzTDSwBdaxkH8FtOuw/9piyoP
	 O/fG9xmzjy81pIvyoojh53amgkKUxn6Dq5YuNOy6ZwriSxfBWJIcST0tdzD45AnyDBo0E
	 b6lXUzXhgo6jzEWDc7Kyl2OXxdK5IyUQRtPj4DNdIJrsRwwD3PUoMX6EXgEhu+PhSZoPE
	 5l6/SCeSUwMEzXiQarM7lCPI3Pfe1H/PotVHUtA0kydVqGzVhNfh96sqwkzsLfjcoHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751192;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=jDqHqxN9u/4GhZxS4FL8S7BfpGPmsb2mpHoP8OMiCqU=;
	b=2ouGE2+YYCWShBg9IXKzBBur2CaTRFZbvuhPITRMQ709SPtnF6gVnMiQfe9U+NHqCfpa
	 SQNWvNcEZQa1xC+1vykudSfTBpcWGu7r8WcEqm8OrdqV9qPGQpvK1ocGDd9KQ84Pu/08C
	 aSzyknwb1tn/5c3jbcq/5sGcBrwCZxOvhIEm3SxR2My7q3DmO1p7XEiHO3WqumyUcRBcL
	 Wrqug7FLf6nP7eMCpgFbdXoDMgO5fu8QEBSh81RkMuP7CZ/AC5Io4JGhZI1jWeJFrHgjr
	 +jBCJJRgORN5NWDEUo6bAt+3JWg1iUJHX++ojdABN3muoO6MnAwT7KubZ1Adk3IyRJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jBX0CBeQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jBX0CBeQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11558606A31D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 17:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11558606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jBX0CBeQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jBX0CBeQ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2173E33697;
	Tue,  8 Dec 2026 17:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796751190; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jDqHqxN9u/4GhZxS4FL8S7BfpGPmsb2mpHoP8OMiCqU=;
	b=jBX0CBeQSNMxCkmvr1loMZagAK5lFnJEi9Wec8mP6crK/m4ji+r28lI5zmxyq6+dNhAOXy
	/yoWz4vLqlojuex91Siqwm3RvElYbrkgkEWXSf7ZDgM9Z8BH8ZCQuu5gHjJS7O0akzNth8
	Z/RwQf+56tuIIQiLrO0PpMK5JbAtg98=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796751190; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jDqHqxN9u/4GhZxS4FL8S7BfpGPmsb2mpHoP8OMiCqU=;
	b=jBX0CBeQSNMxCkmvr1loMZagAK5lFnJEi9Wec8mP6crK/m4ji+r28lI5zmxyq6+dNhAOXy
	/yoWz4vLqlojuex91Siqwm3RvElYbrkgkEWXSf7ZDgM9Z8BH8ZCQuu5gHjJS7O0akzNth8
	Z/RwQf+56tuIIQiLrO0PpMK5JbAtg98=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D2CA41339F;
	Tue,  8 Dec 2026 17:33:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id T/mBKVU/GGvGZAAAD6G6ig
	(envelope-from <mwilck@suse.com>); Tue, 08 Dec 2026 17:33:09 +0000
Message-ID: <dc599d37ee7df55b21ad8c503d2e19485ee58b09.camel@suse.com>
Subject: Re: [PATCH v2 2/3] libmultipath: unmangle WWIDs if necessary
From: Martin Wilck <mwilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: mwilck@suse.de, Christophe Varoqui <christophe.varoqui@opensvc.com>, 
	dm-devel@lists.linux.dev
Date: Tue, 08 Dec 2026 18:33:09 +0100
In-Reply-To: <axgsk1n2LtJL6GEz@redhat.com>
References: <20261006204530.993731-1-mwilck@suse.de>
	 <20261006204530.993731-3-mwilck@suse.de> <axdY6M7MldfU5qkB@redhat.com>
	 <d71b817e74c704ab626c529c25100d901d71d902.camel@suse.com>
	 <axgsk1n2LtJL6GEz@redhat.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-13.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -13.30

On Tue, 2026-12-08 at 11:13 -0500, Benjamin Marzinski wrote:
> On Tue, Dec 08, 2026 at 03:02:42PM +0100, Martin Wilck wrote:
> > On Mon, 2026-12-07 at 20:10 -0500, Benjamin Marzinski wrote:
> > > On Tue, Oct 06, 2026 at 10:45:22PM +0200, mwilck@suse.de=C2=A0wrote:
> > > > From: Martin Wilck <mwilck@suse.com>
> > > > +=09=09=09c =3D strtol(hex, NULL, 16);
> > > > +=09=09=09/* Allow non-ascii unicode, but avoid
> > > > non-
> > > > printable characters */
> > > > +=09=09=09*dst =3D (c & 0x80) || isprint(c) ? c :
> > > > '_';
> > > > +=09=09} else {
> > > > +=09=09=09condlog(3, "%s: wwid \"%s\" contains
> > > > illegal character '%02x'",
> > > > +=09=09=09=09__func__, wwid, (unsigned
> > > > char)*src);
> > >=20
> > > Red Hat uses scsi_id, which has a small issue here. It has always
> > > mangled invalid characters to '_', but it doesn't mangle
> > > multibyte
> > > utf-8
> > > characters. This function works with it, but it will trigger a
> > > warning
> > > whenever a scsi_id returned wwid has an un-escaped multi-byte
> > > utf-8
> > > character.
> > >=20
> > > To make it accept wwids from either sg_inq or scsi_id, we could
> > > just
> > > except (c & 0x80) characters in _is_whitelisted_char(), (trusting
> > > scsi_id to validate the utf-8 characters). Alternatively we could
> > > still
> > > set "invalid =3D true" here, but only print the illegal character
> > > message
> > > if !(c & 0x80). But that would produce the odd effect that a
> > > scsi_id
> > > returned wwid that contains a real \xHH sequence would get it
> > > unmangled
> > > by multipath if it came before any multi-byte utf-8 characters,
> > > but
> > > not
> > > after.
> >=20
> > To the best of my knowledge, the two cases will both not be
> > unmangled.
> > I will add a test case in tests/wwid_unmangle.c to demonstrate it.
> > And I will change the code not to print a warning at level 3 if a=20
> > character with bit 7 set is encountered.
> >=20
> > Let me know if I am overlooking something.
>=20
> Nope. Brain fart. The actual difference would be that a WWID with a
> \xHH
> sequence would get unmangled, unless it also included an unmangled
> multi-byte utf-8 character (possible with scsi_id, but not sg_inq).
> Right? Or am I still think about this wrong?

It's mind-boggling. I hope this table gets it right (orig: original
string, udev: mangled after udev processing, mpath: unmangled by mpath,
dm(device): device name mangled by libdm, dm(user): device name
unmangled by libdm again):

| tool    | orig    | udev              | mpath   | dm(device)        | dm(=
user) |
|---------+---------+--------------------+---------+--------------------+--=
--------|
| sg_inq  | X,Y;    | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X=
,Y;     |
| scsi_id | X,Y;    | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X=
,Y;     |
| sg_inq  | X=E2=86=92Y;    | X\xe2\x86\x92Y\x3b | X=E2=86=92Y;    | X\xe2\=
x86\x92Y\x3b | X=E2=86=92Y;     |
| scsi_id | X=E2=86=92Y;    | X=E2=86=92Y\x3b            | X=E2=86=92Y\x3b =
| error              | error    |
| sg_inq  | X,Y\x3b | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X=
,Y;     |
| scsi_id | X,Y\x3b | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X=
,Y;     |
| sg_inq  | X=E2=86=92Y\x3b | X\xe2\x86\x92Y\x3b | X=E2=86=92Y;    | X\xe2\=
x86\x92Y\x3b | X=E2=86=92Y;     |
| scsi_id | X=E2=86=92Y\x3b | X=E2=86=92Y\x3b            | X=E2=86=92Y\x3b =
| error              | error    |

The problem is IMO that scsi_id (more precisely, udev) and device-
mapper use different logic. device-mapper doesn't accept names that mix
unicode (or any disallowed character) with \xHH=C2=A0sequences, at least
with the default "--manglename auto" setting.

> # dmsetup rename vg-scratch 'X,Y\x3b'
> The new name "X,Y\x3b" contains mixed mangled and unmangled characters or=
 it's already mangled improperly.
> Failed to mangle new device name "X,Y\x3b"
> Command failed.

The behavior above is not a regression of multipath-tools, because with
scsi_id, the error in=C2=A0libdm would have occured=C2=A0before as well.

The only way to make scsi_id work with "mixed" WWID strings like this
would be to set DM_DEFAULT_NAME_MANGLING_MODE=3Dnone in the environment.
Perhaps multipathd should also honour this environment variable and
never attempt to unmangle anything if it is set, what do you think?

Regards
Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
