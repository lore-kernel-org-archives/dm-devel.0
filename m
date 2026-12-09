Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810119;
	b=TkmSq7GUog6ZhhFdd54r5815KId1slurGp00BL4TEetm31523lG/Zepu271OBAvcu0vK
	 NXJXELonBczquRnEtjGmCg8honWCTVN1TjqxXJxnBBctIrTZlXHrR3OfNEuBlZ+DcgHC4
	 HfYDKHdct/9o0oKYKC4H8caNhYEPhBkxZc62nrxI5Ac90zcJiZqo5j0l0PDxLY8nacbMs
	 GilxffMISSHxjUmYCSZiDNLSOl0aN5JWQok8WyEqwC8TzOMJL0z+s6d90Xx2QDc2q95Zg
	 KX+6J2L+2p0Egb3iMbj2FIsSGXp8i1PcrMCqfJ/+j41bMmdEoKiid2ytaURwpCan+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810119;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=rQS+GwmFoae0u/UjLuhlfYcv/cQraswNh0M6epLRQps=;
	b=lzjQje272Fmzv6w6UgbMHWPFTwZkut8kR2/x+54FcKipIBuXzzEqFFj5hxvGuEX64lPr
	 rjZOd0+oO+39CeOcijQN0Aown6SsluIPjWfANAMAdY+TVaDFvFskW4Mcl+Sc7ojpuDA9T
	 cxFC59bItoikXyD20et5VKWUZnlBVwLB74IaCpK/fAHOaxHTNVRbFGNvntIBr4N9RPV2+
	 Ie0dWQI3DCZ+PqkI57PlWBQnHWVj577++wrKDu6WMl0WmsYnpdYLrSHECdh1bKeRF99uN
	 SgjRCbkKIYaHUk4zny7Nj9u+J8BtZnQxuXBDj53fLoGSUG2Sm8gj/+pYbhhsw12Yp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=CbPeDddf;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=CbPeDddf;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD824606A31D
	for <dm-devel@lists.linux.dev>; Wed,  9 Dec 2026 09:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD824606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=CbPeDddf;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=CbPeDddf
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 026BD1FF1E;
	Wed,  9 Dec 2026 09:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796810117; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rQS+GwmFoae0u/UjLuhlfYcv/cQraswNh0M6epLRQps=;
	b=CbPeDddfwCb4W+VvRwnf1516a7CyWNLYAHoZ7909B2WbOyJUPvDefg22YryPeHqDkCxtRX
	avnJ10lkcaQkwiYunvyTC9oZvcu077orcciQLUPGCqSD2RzfQm8x8sQaLrEkBwVv+jsKgl
	mR4KEhoLUZUJ8yRmxemSRPR1ppqFu80=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796810117; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rQS+GwmFoae0u/UjLuhlfYcv/cQraswNh0M6epLRQps=;
	b=CbPeDddfwCb4W+VvRwnf1516a7CyWNLYAHoZ7909B2WbOyJUPvDefg22YryPeHqDkCxtRX
	avnJ10lkcaQkwiYunvyTC9oZvcu077orcciQLUPGCqSD2RzfQm8x8sQaLrEkBwVv+jsKgl
	mR4KEhoLUZUJ8yRmxemSRPR1ppqFu80=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ADED0134AB;
	Wed,  9 Dec 2026 09:55:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mcZ8IIQlGWuEaQAAD6G6ig
	(envelope-from <mwilck@suse.com>); Wed, 09 Dec 2026 09:55:16 +0000
Message-ID: <4901ed2cd9b2938ca91c9bd86d0c15f52734389b.camel@suse.com>
Subject: Re: [PATCH v2 2/3] libmultipath: unmangle WWIDs if necessary
From: Martin Wilck <mwilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: mwilck@suse.de, Christophe Varoqui <christophe.varoqui@opensvc.com>, 
	dm-devel@lists.linux.dev
Date: Wed, 09 Dec 2026 10:55:16 +0100
In-Reply-To: <axhJLC9L9iEb87Pc@redhat.com>
References: <20261006204530.993731-1-mwilck@suse.de>
		 <20261006204530.993731-3-mwilck@suse.de> <axdY6M7MldfU5qkB@redhat.com>
		 <d71b817e74c704ab626c529c25100d901d71d902.camel@suse.com>
		 <axgsk1n2LtJL6GEz@redhat.com>
		 <dc599d37ee7df55b21ad8c503d2e19485ee58b09.camel@suse.com>
		 <axhJLC9L9iEb87Pc@redhat.com>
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
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_COUNT_TWO(0.00)[2];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -13.30

On Tue, 2026-12-08 at 13:15 -0500, Benjamin Marzinski wrote:
> On Tue, Dec 08, 2026 at 06:33:09PM +0100, Martin Wilck wrote:
> > On Tue, 2026-12-08 at 11:13 -0500, Benjamin Marzinski wrote:
> > > On Tue, Dec 08, 2026 at 03:02:42PM +0100, Martin Wilck wrote:
> > > > On Mon, 2026-12-07 at 20:10 -0500, Benjamin Marzinski wrote:
> > > > > On Tue, Oct 06, 2026 at 10:45:22PM +0200,
> > > > > mwilck@suse.de=C2=A0wrote:
> > > > > > From: Martin Wilck <mwilck@suse.com>
> > > > > > + c =3D strtol(hex, NULL, 16);
> > > > > > + /* Allow non-ascii unicode, but avoid
> > > > > > non-
> > > > > > printable characters */
> > > > > > + *dst =3D (c & 0x80) || isprint(c) ? c :
> > > > > > '_';
> > > > > > + } else {
> > > > > > + condlog(3, "%s: wwid \"%s\" contains
> > > > > > illegal character '%02x'",
> > > > > > + __func__, wwid, (unsigned
> > > > > > char)*src);
> > > > >=20
> > > > > Red Hat uses scsi_id, which has a small issue here. It has
> > > > > always
> > > > > mangled invalid characters to '_', but it doesn't mangle
> > > > > multibyte
> > > > > utf-8
> > > > > characters. This function works with it, but it will trigger
> > > > > a
> > > > > warning
> > > > > whenever a scsi_id returned wwid has an un-escaped multi-byte
> > > > > utf-8
> > > > > character.
> > > > >=20
> > > > > To make it accept wwids from either sg_inq or scsi_id, we
> > > > > could
> > > > > just
> > > > > except (c & 0x80) characters in _is_whitelisted_char(),
> > > > > (trusting
> > > > > scsi_id to validate the utf-8 characters). Alternatively we
> > > > > could
> > > > > still
> > > > > set "invalid =3D true" here, but only print the illegal
> > > > > character
> > > > > message
> > > > > if !(c & 0x80). But that would produce the odd effect that a
> > > > > scsi_id
> > > > > returned wwid that contains a real \xHH sequence would get it
> > > > > unmangled
> > > > > by multipath if it came before any multi-byte utf-8
> > > > > characters,
> > > > > but
> > > > > not
> > > > > after.
> > > >=20
> > > > To the best of my knowledge, the two cases will both not be
> > > > unmangled.
> > > > I will add a test case in tests/wwid_unmangle.c to demonstrate
> > > > it.
> > > > And I will change the code not to print a warning at level 3 if
> > > > a=20
> > > > character with bit 7 set is encountered.
> > > >=20
> > > > Let me know if I am overlooking something.
> > >=20
> > > Nope. Brain fart. The actual difference would be that a WWID with
> > > a
> > > \xHH
> > > sequence would get unmangled, unless it also included an
> > > unmangled
> > > multi-byte utf-8 character (possible with scsi_id, but not
> > > sg_inq).
> > > Right? Or am I still think about this wrong?
> >=20
> > It's mind-boggling. I hope this table gets it right (orig: original
> > string, udev: mangled after udev processing, mpath: unmangled by
> > mpath,
> > dm(device): device name mangled by libdm, dm(user): device name
> > unmangled by libdm again):
> >=20
> > > tool=C2=A0=C2=A0=C2=A0 | orig=C2=A0=C2=A0=C2=A0 | udev=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | mpath=C2=
=A0=C2=A0 |
> > > dm(device)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | dm(user) |
> > > ---------+---------+--------------------+---------+--------------
> > > ------+----------|
> > > sg_inq=C2=A0 | X,Y;=C2=A0=C2=A0=C2=A0 | X\x2cY\x3b=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | X,Y;=C2=A0=C2=A0=C2=A0 |
> > > X\x2cY\x3b=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | X,Y;=C2=
=A0=C2=A0=C2=A0=C2=A0 |
> > > scsi_id | X,Y;=C2=A0=C2=A0=C2=A0 | X\x2cY\x3b=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | X,Y;=C2=A0=C2=A0=C2=A0 |
> > > X\x2cY\x3b=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | X,Y;=C2=
=A0=C2=A0=C2=A0=C2=A0 |
> > > sg_inq=C2=A0 | X=E2=86=92Y;=C2=A0=C2=A0=C2=A0 | X\xe2\x86\x92Y\x3b | =
X=E2=86=92Y;=C2=A0=C2=A0=C2=A0 |
> > > X\xe2\x86\x92Y\x3b | X=E2=86=92Y;=C2=A0=C2=A0=C2=A0=C2=A0 |
> > > scsi_id | X=E2=86=92Y;=C2=A0=C2=A0=C2=A0 | X=E2=86=92Y\x3b=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | X=E2=86=92Y\x3b=
 |
> > > error=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 | error=C2=A0=C2=A0=C2=A0 |
> > > sg_inq=C2=A0 | X,Y\x3b | X\x2cY\x3b=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 | X,Y;=C2=A0=C2=A0=C2=A0 |
> > > X\x2cY\x3b=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | X,Y;=C2=
=A0=C2=A0=C2=A0=C2=A0 |
> > > scsi_id | X,Y\x3b | X\x2cY\x3b=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | X,Y;=C2=A0=C2=A0=C2=A0 |
> > > X\x2cY\x3b=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | X,Y;=C2=
=A0=C2=A0=C2=A0=C2=A0 |
> > > sg_inq=C2=A0 | X=E2=86=92Y\x3b | X\xe2\x86\x92Y\x3b | X=E2=86=92Y;=C2=
=A0=C2=A0=C2=A0 |
> > > X\xe2\x86\x92Y\x3b | X=E2=86=92Y;=C2=A0=C2=A0=C2=A0=C2=A0 |
> > > scsi_id | X=E2=86=92Y\x3b | X=E2=86=92Y\x3b=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | X=E2=86=92Y\x3b |
> > > error=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 | error=C2=A0=C2=A0=C2=A0 |
> >=20
> > The problem is IMO that scsi_id (more precisely, udev) and device-
> > mapper use different logic. device-mapper doesn't accept names that
> > mix
> > unicode (or any disallowed character) with \xHH=C2=A0sequences, at leas=
t
> > with the default "--manglename auto" setting.
> >=20
> > > # dmsetup rename vg-scratch 'X,Y\x3b'
> > > The new name "X,Y\x3b" contains mixed mangled and unmangled
> > > characters or it's already mangled improperly.
> > > Failed to mangle new device name "X,Y\x3b"
> > > Command failed.
> >=20
> > The behavior above is not a regression of multipath-tools, because
> > with
> > scsi_id, the error in=C2=A0libdm would have occured=C2=A0before as well=
.
> >=20
> > The only way to make scsi_id work with "mixed" WWID strings like
> > this
> > would be to set DM_DEFAULT_NAME_MANGLING_MODE=3Dnone in the
> > environment.
> > Perhaps multipathd should also honour this environment variable and
> > never attempt to unmangle anything if it is set, what do you think?
>=20
> Doesn't my first suggestion, having _is_whitelisted_char() accept
> characters with (c & 0x80) and trusting udev to only pass us valid
> utf-8
> characters where that's true, work?

You're right, this causes less issues.

I'll give this another spin, and try to fix more corner cases.=20

Martin
---
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
